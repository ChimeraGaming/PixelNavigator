"""Read exact Emerald-derived native Dex records using their own species-number getters."""
import argparse,hashlib,json
from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
from importlib.machinery import SourceFileLoader

ROOT=Path(__file__).resolve().parents[1]
Helpers=SourceFileLoader('emerald_dex_metadata_helpers',str(ROOT/'Scripts/Repair-Hearth-Dex.py')).load_module()
PROFILES={
    'pokemon_glazed':{'md5':'9b6cb066345ac85122ffcb6af8309335','dex':0x56B5B0,'numbers':0x31DC82,'count':411},
    'pokemon_hyper_emerald':{'md5':'10678f513b451cf6d0b17942d4c3e679','dex':0x1250000,'numbers':0xF50370,'count':1196}
}

def repair(game,rom_path,input_path,output_path):
    profile=PROFILES[game];rom=rom_path.read_bytes()
    if hashlib.md5(rom).hexdigest()!=profile['md5']:raise ValueError('Exact original ROM fingerprint differs')
    if Helpers.word(rom,0xBFA20)!=profile['dex']+0x08000000 or Helpers.word(rom,0x6D4BC)!=profile['numbers']+0x08000000:
        raise ValueError('Original Dex/category and species-number getter pointers differ')
    signature=bytes.fromhex('00b50004010c002908d00348013949000918088803e00000')
    if rom[0x6D4A4:0x6D4BC]!=signature:raise ValueError('Original species-number getter routine differs')
    replacements={};unavailable=[];changed=0;sources=[]
    with ZipFile(input_path) as package:
        species=json.loads(package.read('battle_dex/species.json'))
        for entry in species:
            sid=entry['id']
            if not 1<=sid<=profile['count']:raise ValueError('Catalog ID exceeds original getter table')
            native=Helpers.half(rom,profile['numbers']+(sid-1)*2)
            old={k:entry.get(k) for k in ('nationalDex','category','height','weight','description')}
            entry['nativeDexNumber']=native
            if native>0:entry['nationalDex']=native
            else:entry.pop('nationalDex',None)
            at=profile['dex']+native*32
            try:
                if not 1<=native<=profile['count']:raise ValueError('Native Dex has no number for this species')
                category=Helpers.text(rom,at,12)
                description_at=Helpers.pointer(rom,at+16)
                description=Helpers.text(rom,description_at,2048)
                if not category.strip() or not description.strip():raise ValueError('Original record has no metadata')
                entry.update(category=category,height=Helpers.half(rom,at+12),weight=Helpers.half(rom,at+14),
                             description=description,dexMetadataAvailable=True)
                sources.append({'id':sid,'nativeDexNumber':native,'record':at,'description':description_at})
            except (ValueError,IndexError):
                entry.update(category='',height=0,weight=0,description='',dexMetadataAvailable=False)
                unavailable.append({'id':sid,'name':entry['name'],'nativeDexNumber':native})
            changed+=old!={k:entry.get(k) for k in old}
        replacements['battle_dex/species.json']=json.dumps(species,ensure_ascii=False,separators=(',',':')).encode('utf-8')
        report=json.loads(package.read('battle_dex/extraction_report.json'))
        report['dexMetadataRepair']={'romMd5':profile['md5'],'dexEntriesOffset':profile['dex'],'dexEntriesStride':32,
            'speciesNumberTable':profile['numbers'],'speciesNumberGetter':0x6D4A4,'categoryField':0,'heightField':12,
            'weightField':14,'descriptionPointerField':16,'recordsChanged':changed,'verifiedMetadataRecords':len(sources),
            'unavailableOriginalMetadata':unavailable,'sources':sources,
            'limits':['Missing original metadata remains unavailable','Pictures and native menu appearance are not verified by this metadata repair']}
        replacements['battle_dex/extraction_report.json']=json.dumps(report,ensure_ascii=False,indent=2).encode('utf-8')
        untouched={};temporary=output_path.with_suffix(output_path.suffix+'.tmp')
        with ZipFile(temporary,'w',ZIP_DEFLATED,compresslevel=6) as out:
            for info in package.infolist():
                raw=replacements.pop(info.filename,None)
                if raw is None:raw=package.read(info.filename);untouched[info.filename]=hashlib.sha256(raw).hexdigest()
                out.writestr(info,raw)
            for name,raw in replacements.items():out.writestr(name,raw)
    with ZipFile(temporary) as out:
        for name,sha in untouched.items():
            if hashlib.sha256(out.read(name)).hexdigest()!=sha:raise ValueError('An unrelated package entry changed')
        if out.testzip() is not None:raise ValueError('Package CRC validation failed')
    temporary.replace(output_path)
    print(json.dumps({'game':game,'species':len(species),'metadataVerified':len(sources),'unavailableOriginalMetadata':len(unavailable),
                     'recordsChanged':changed,'untouchedEntries':len(untouched),'sha256':hashlib.sha256(output_path.read_bytes()).hexdigest()}),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--game',choices=list(PROFILES),required=True)
    p.add_argument('--rom',type=Path,required=True);p.add_argument('--input',type=Path,required=True);p.add_argument('--output',type=Path,required=True)
    a=p.parse_args();repair(a.game,a.rom,a.input,a.output)
