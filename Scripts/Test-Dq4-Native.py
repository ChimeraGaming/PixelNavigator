"""Isolated native PS1 replay using the user's disc and existing firmware."""
import argparse
import ctypes as C
import hashlib
import importlib.util
import json
import shutil
import struct
import time
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('retro_base', ROOT / 'Scripts/Test-FF3-Nes-Native.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
base.BUTTONS.update({'y': 1, 'x': 9, 'l': 10, 'r': 11, 'l2': 12, 'r2': 13})


class Dq4Replay(base.MesenRunner):
    def __init__(self, core, disc, output, firmware):
        folder = Path(output).resolve() / 'system'
        folder.mkdir(parents=True, exist_ok=True)
        for name in ('scph5500.bin', 'scph5501.bin', 'scph5502.bin'):
            if firmware is not None:
                shutil.copyfile(Path(firmware) / name, folder / name)
            elif (folder / name).exists():
                raise ValueError('OpenBIOS comparison requires a fresh isolated system folder')
        self.overrides = {b'swanstation_GPU_Renderer': b'Software',
                          b'swanstation_BIOS_PatchFastBoot': b'true',
                          b'swanstation_Console_Region': b'Auto',
                          b'swanstation_CDROM_LoadImageToRAM': b'false'}
        super().__init__(core, disc, output)
        self.timeline = []
        self.core.retro_get_memory_data.argtypes = [C.c_uint]
        self.core.retro_get_memory_data.restype = C.c_void_p
        self.core.retro_get_memory_size.argtypes = [C.c_uint]
        self.core.retro_get_memory_size.restype = C.c_size_t
        self.core.retro_set_controller_port_device.argtypes = [C.c_uint, C.c_uint]
        self.core.retro_set_controller_port_device(0, 1)

    def environment(self, command, data):
        cmd = command & 0xffff
        if cmd == 15:
            variable = C.cast(data, C.POINTER(base.Variable)).contents
            if variable.key in self.overrides:
                variable.value = self.overrides[variable.key]
                return True
        if cmd == 39:
            C.cast(data, C.POINTER(C.c_uint))[0] = 0
            return True
        if cmd == 47:
            C.cast(data, C.POINTER(C.c_uint))[0] = 3
            return True
        if cmd == 6:
            return True
        return super().environment(command, data)

    def memory(self, kind):
        size = self.core.retro_get_memory_size(kind)
        pointer = self.core.retro_get_memory_data(kind)
        return C.string_at(pointer, size) if pointer and size else b''

    def native_summary(self):
        pointer = self.core.retro_get_memory_data(2)
        if not pointer:
            return None
        def at(address, fmt):
            return struct.unpack(fmt, C.string_at(pointer + (address & 0x1fffff), struct.calcsize(fmt)))
        return {'mapIds': [at(a, '<H')[0] for a in (0x800c392a, 0x800de7d2, 0x800ded02, 0x800e0382)],
                'position': at(0x800debb0, '<3i'), 'positionCopy': at(0x800debc0, '<3i'),
                'cameraCopy': at(0x800c22b8, '<3i'), 'actorPosition': at(0x800c2c6c, '<3i'),
                'actorHeader': at(0x800c2c38, '<4I'), 'actorDirection': at(0x800c2d78, '<4h')}

    def run(self, frames, buttons, capture_every=0, prefix='frame'):
        self.held = {base.BUTTONS[b.lower()] for b in buttons}
        for i in range(frames):
            begin = time.perf_counter_ns()
            self.core.retro_run()
            self.frame += 1
            state = self.native_summary()
            self.timeline.append({'frame': self.frame, 'buttons': buttons, 'state': state,
                                  'emulationNs': time.perf_counter_ns() - begin})
            if capture_every and (i + 1) % capture_every == 0:
                self.capture('%s-%06d' % (prefix, self.frame))

    def capture(self, name):
        path = self.output / name
        path.parent.mkdir(parents=True, exist_ok=True)
        regions = {}
        for kind, label in ((2, 'ram'), (3, 'vram'), (0, 'save')):
            data = self.memory(kind)
            if data:
                path.with_name(path.name + '-' + label + '.bin').write_bytes(data)
                regions[label] = {'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}
        image_size = None
        if self.picture:
            raw, width, height, pitch, fmt = self.picture
            mode = 'BGRX' if fmt == 1 else ('BGR;16' if fmt == 2 else 'BGR;15')
            Image.frombytes('RGB', (width, height), raw, 'raw', mode, pitch).save(path.with_suffix('.png'))
            image_size = [width, height]
        result = {'frame': self.frame, 'name': name, 'regions': regions, 'imageSize': image_size,
                  'state': self.native_summary()}
        path.with_suffix('.json').write_text(json.dumps(result, indent=2))
        self.trace.append(result)
        print(json.dumps(result), flush=True)
        return result

    def finish(self):
        report = {'core': self.info, 'coreSha256': self.core_sha256, 'frames': self.frame,
                  'discSha256': hashlib.sha256(self.rom_data).hexdigest(),
                  'options': {key.decode(): value.decode() for key, value in self.options.items()},
                  'overrides': {key.decode(): value.decode() for key, value in self.overrides.items()},
                  'captures': self.trace, 'isolatedSaves': True, 'deviceActions': 0}
        (self.output / 'report.json').write_text(json.dumps(report, indent=2))
        (self.output / 'timeline.json').write_text(json.dumps(self.timeline))
        self.core.retro_unload_game()
        self.core.retro_deinit()
        return report


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--disc', default=str(ROOT / 'build/dq4-ps1-053/deliverables/Dragon Quest IV (English v1.3).chd'))
    parser.add_argument('--core', default=str(ROOT / 'build/dq4-ps1-053/test-emulator/swanstation_libretro.dll'))
    parser.add_argument('--firmware', default=str(ROOT / 'build/dq4-ps1-053/test-emulator/system'))
    parser.add_argument('--output', default=str(ROOT / 'build/dq4-ps1-053/test-emulator/boot'))
    parser.add_argument('--frames', type=int, default=600)
    parser.add_argument('--steps')
    parser.add_argument('--load-state')
    parser.add_argument('--save-state')
    parser.add_argument('--hle', action='store_true', help='Compare the built-in OpenBIOS in a fresh private output folder')
    args = parser.parse_args()
    replay = Dq4Replay(args.core, args.disc, args.output, None if args.hle else args.firmware)
    try:
        if args.load_state:
            replay.load_state(args.load_state)
        steps = json.loads(Path(args.steps).read_text()) if args.steps else [{'frames': args.frames, 'snapshot': 'boot'}]
        for step in steps:
            replay.run(step.get('frames', 1), step.get('buttons', []), step.get('capture_every', 0), step.get('prefix', 'frame'))
            if step.get('snapshot'):
                replay.capture(step['snapshot'])
            if step.get('save_state'):
                replay.save_state(Path(args.output) / step['save_state'])
        if args.save_state:
            replay.save_state(args.save_state)
    finally:
        replay.finish()


if __name__ == '__main__':
    main()
