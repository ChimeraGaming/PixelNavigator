import argparse
import ctypes as C
import hashlib
import json
from pathlib import Path
from PIL import Image

# Standalone libretro test runner. It uses only its own save and state folders.
ROOT = Path(__file__).resolve().parents[1]
DEFAULT_TEST = ROOT / 'build/ff3-nes-053/test-emulator'
BUTTONS = {'b': 0, 'select': 2, 'start': 3, 'up': 4, 'down': 5,
           'left': 6, 'right': 7, 'a': 8}

class GameInfo(C.Structure):
    _fields_ = [('path', C.c_char_p), ('data', C.c_void_p), ('size', C.c_size_t), ('meta', C.c_char_p)]
class SystemInfo(C.Structure):
    _fields_ = [('name', C.c_char_p), ('version', C.c_char_p), ('extensions', C.c_char_p),
                ('need_fullpath', C.c_bool), ('block_extract', C.c_bool)]
class Variable(C.Structure):
    _fields_ = [('key', C.c_char_p), ('value', C.c_char_p)]
class MemoryDescriptor(C.Structure):
    _fields_ = [('flags', C.c_uint64), ('ptr', C.c_void_p), ('offset', C.c_size_t),
                ('start', C.c_size_t), ('select', C.c_size_t), ('disconnect', C.c_size_t),
                ('length', C.c_size_t), ('addrspace', C.c_char_p)]
class MemoryMap(C.Structure):
    _fields_ = [('descriptors', C.POINTER(MemoryDescriptor)), ('count', C.c_uint)]

ENV = C.CFUNCTYPE(C.c_bool, C.c_uint, C.c_void_p)
VIDEO = C.CFUNCTYPE(None, C.c_void_p, C.c_uint, C.c_uint, C.c_size_t)
AUDIO = C.CFUNCTYPE(None, C.c_int16, C.c_int16)
AUDIO_BATCH = C.CFUNCTYPE(C.c_size_t, C.POINTER(C.c_int16), C.c_size_t)
INPUT_POLL = C.CFUNCTYPE(None)
INPUT_STATE = C.CFUNCTYPE(C.c_int16, C.c_uint, C.c_uint, C.c_uint, C.c_uint)

class MesenRunner:
    def __init__(self, core, rom, output):
        self.output = Path(output).resolve()
        self.output.mkdir(parents=True, exist_ok=True)
        self.save_dir = self.output / 'saves'
        self.system_dir = self.output / 'system'
        self.save_dir.mkdir(exist_ok=True)
        self.system_dir.mkdir(exist_ok=True)
        self.strings = [str(self.system_dir).encode(), str(self.save_dir).encode()]
        self.options = {}
        self.regions = []
        self.frame = 0
        self.held = set()
        self.picture = None
        self.pixel_format = 1
        self.commands = set()
        self.trace = []
        self.core_sha256 = hashlib.sha256(Path(core).read_bytes()).hexdigest()
        self.core = C.CDLL(str(Path(core).resolve()))
        self.callbacks = [ENV(self.environment), VIDEO(self.video), AUDIO(lambda a,b: None),
                          AUDIO_BATCH(lambda p,n: n), INPUT_POLL(lambda: None), INPUT_STATE(self.input)]
        setters = ['retro_set_environment', 'retro_set_video_refresh', 'retro_set_audio_sample',
                   'retro_set_audio_sample_batch', 'retro_set_input_poll', 'retro_set_input_state']
        for index, (name, callback) in enumerate(zip(setters, self.callbacks)):
            if index == 1:
                self.core.retro_init()
            f = getattr(self.core, name)
            f.argtypes = [type(callback)]
            f(callback)
        self.core.retro_get_system_info.argtypes = [C.POINTER(SystemInfo)]
        info = SystemInfo()
        self.core.retro_get_system_info(C.byref(info))
        self.info = {'name': info.name.decode(), 'version': info.version.decode(),
                     'extensions': info.extensions.decode(), 'need_fullpath': info.need_fullpath}
        self.rom_path = str(Path(rom).resolve()).encode()
        self.rom_data = Path(rom).read_bytes()
        self.rom_buffer = C.create_string_buffer(self.rom_data)
        game = GameInfo(self.rom_path, C.cast(self.rom_buffer, C.c_void_p), len(self.rom_data), None)
        self.core.retro_load_game.argtypes = [C.POINTER(GameInfo)]
        self.core.retro_load_game.restype = C.c_bool
        if not self.core.retro_load_game(C.byref(game)):
            raise RuntimeError('Mesen could not load the ROM')
        self.core.retro_serialize_size.restype = C.c_size_t
        self.core.retro_serialize.argtypes = [C.c_void_p, C.c_size_t]
        self.core.retro_serialize.restype = C.c_bool
        self.core.retro_unserialize.argtypes = [C.c_void_p, C.c_size_t]
        self.core.retro_unserialize.restype = C.c_bool

    def environment(self, command, data):
        cmd = command & 0xffff
        self.commands.add(command)
        if cmd == 9:
            C.cast(data, C.POINTER(C.c_char_p))[0] = self.strings[0]
            return True
        if cmd == 31:
            C.cast(data, C.POINTER(C.c_char_p))[0] = self.strings[1]
            return True
        if cmd == 10:
            self.pixel_format = C.cast(data, C.POINTER(C.c_int))[0]
            return self.pixel_format in (0,1,2)
        if cmd == 3:
            C.cast(data, C.POINTER(C.c_bool))[0] = True
            return True
        if cmd == 15:
            var = C.cast(data, C.POINTER(Variable)).contents
            var.value = self.options.get(var.key, None)
            return var.value is not None
        if cmd == 16:
            variables = C.cast(data, C.POINTER(Variable))
            index = 0
            while variables[index].key:
                key = variables[index].key
                value = variables[index].value
                choices = value.split(b'; ', 1)[-1].split(b'|')
                self.options[key] = choices[0]
                index += 1
            return True
        if cmd == 17:
            C.cast(data, C.POINTER(C.c_bool))[0] = False
            return True
        if cmd == 36:
            memory = C.cast(data, C.POINTER(MemoryMap)).contents
            self.regions = []
            for i in range(memory.count):
                d = memory.descriptors[i]
                self.regions.append({'start': d.start, 'length': d.length,
                    'ptr': d.ptr, 'offset': d.offset, 'select': d.select,
                    'disconnect': d.disconnect, 'flags': d.flags})
            return True
        if cmd == 52:
            C.cast(data, C.POINTER(C.c_uint))[0] = 0
            return True
        if cmd == 51:
            return True
        if cmd in (1, 8, 11, 18, 32, 35, 37, 44):
            return True
        return False

    def video(self, data, width, height, pitch):
        if data and data != C.c_void_p(-1).value:
            self.picture = (C.string_at(data, pitch * height), width, height, pitch, self.pixel_format)

    def input(self, port, device, index, button):
        if port != 0 or device != 1:
            return 0
        if button == 256:
            return sum(1 << b for b in self.held)
        return int(button in self.held)

    def read(self, address, count):
        result = bytearray()
        while len(result) < count:
            cursor = address + len(result)
            candidates = [r for r in self.regions if r['start'] <= cursor < r['start'] + r['length']]
            if not candidates:
                raise RuntimeError('Unmapped CPU memory %04x' % cursor)
            region = candidates[0]
            if region['select'] or region['disconnect']:
                raise RuntimeError('Unexpected masked memory descriptor')
            amount = min(count - len(result), region['start'] + region['length'] - cursor)
            result.extend(C.string_at(region['ptr'] + region['offset'] + cursor - region['start'], amount))
        return bytes(result)

    def save_state(self, path):
        size = self.core.retro_serialize_size()
        data = C.create_string_buffer(size)
        if not self.core.retro_serialize(data, size):
            raise RuntimeError('State serialization failed')
        Path(path).write_bytes(data.raw)

    def load_state(self, path):
        data = Path(path).read_bytes()
        buffer = C.create_string_buffer(data)
        if not self.core.retro_unserialize(buffer, len(data)):
            raise RuntimeError('State restore failed')

    def capture(self, name):
        base = self.output / name
        base.parent.mkdir(parents=True, exist_ok=True)
        ram = self.read(0, 0x800)
        sram = self.read(0x6000, 0x2000)
        base.with_suffix('.ram.bin').write_bytes(ram)
        base.with_suffix('.sram.bin').write_bytes(sram)
        report = {'frame': self.frame, 'buttons': [n for n,b in BUTTONS.items() if b in self.held],
                  'ram_sha256': hashlib.sha256(ram).hexdigest(), 'sram_sha256': hashlib.sha256(sram).hexdigest(),
                  'ram_head': ram[:128].hex(), 'name': name}
        base.with_suffix('.json').write_text(json.dumps(report,indent=2)+'\n')
        self.trace.append(report)
        if self.picture:
            raw, w, h, pitch, fmt = self.picture
            if fmt == 1:
                image = Image.frombytes('RGB', (w,h), raw, 'raw', 'BGRX', pitch)
            else:
                mode = 'BGR;16' if fmt == 2 else 'BGR;15'
                image = Image.frombytes('RGB', (w,h), raw, 'raw', mode, pitch)
            image.save(base.with_suffix('.png'))
        return report

    def run(self, frames, buttons, capture_every=0, prefix='frame'):
        self.held = {BUTTONS[b.lower()] for b in buttons}
        for i in range(frames):
            self.core.retro_run()
            self.frame += 1
            if capture_every and (i+1) % capture_every == 0:
                self.capture('%s-%06d' % (prefix, self.frame))

    def finish(self):
        serializable = [{k:v for k,v in r.items() if k != 'ptr'} for r in self.regions]
        report = {'core': self.info, 'core_sha256': self.core_sha256, 'frames': self.frame,
                  'rom_sha256': hashlib.sha256(self.rom_data).hexdigest(),
                  'ra_md5': hashlib.md5(self.rom_data[16:]).hexdigest(),
                  'regions': serializable, 'environment_commands': sorted(self.commands),
                  'options': {k.decode(): v.decode() for k,v in self.options.items()}, 'captures': self.trace}
        (self.output/'report.json').write_text(json.dumps(report,indent=2)+'\n')
        self.core.retro_unload_game()
        self.core.retro_deinit()
        return report


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--core', default=str(DEFAULT_TEST/'mesen_libretro.dll'))
    parser.add_argument('--rom', default=str(ROOT/'build/ff3-nes-053/ready/Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush).nes'))
    parser.add_argument('--output', default=str(DEFAULT_TEST/'boot'))
    parser.add_argument('--steps')
    parser.add_argument('--frames', type=int, default=300)
    parser.add_argument('--load-state')
    parser.add_argument('--save-state')
    args = parser.parse_args()
    runner = MesenRunner(args.core, args.rom, args.output)
    if args.load_state:
        runner.load_state(args.load_state)
    steps = json.loads(Path(args.steps).read_text()) if args.steps else [{'frames': args.frames, 'snapshot': 'boot'}]
    try:
        for step in steps:
            runner.run(step.get('frames',1), step.get('buttons',[]), step.get('capture_every',0), step.get('prefix','frame'))
            if step.get('snapshot'):
                runner.capture(step['snapshot'])
            if step.get('save_state'):
                runner.save_state(Path(args.output)/step['save_state'])
        if args.save_state:
            runner.save_state(args.save_state)
    finally:
        report = runner.finish()
    print(json.dumps({'frames': report['frames'], 'captures': len(report['captures']), 'core': report['core'], 'output': args.output}))

if __name__ == '__main__':
    main()
