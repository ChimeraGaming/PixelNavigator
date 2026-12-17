"""Read DQ5's signed fixed-point animation curves without changing game state."""
from bisect import bisect_right
import struct


def signed32(value):
    return (value + 0x80000000) % 0x100000000 - 0x80000000


class NativeCurve:
    def __init__(self, data, offset=0):
        if offset < 0 or offset + 4 > len(data):
            raise ValueError('Curve header bounds')
        count, self.kind = struct.unpack_from('<HH', data, offset)
        self.count = count
        self.starts = []
        self.values = []
        self.deltas = []
        self.lengths = []
        self.frames = 0
        self.constant = None
        if self.kind == 4:
            if count != 1 or offset + 8 > len(data):
                raise ValueError('Constant curve bounds')
            self.constant = struct.unpack_from('<i', data, offset + 4)[0]
            self.bytes = 8
            return
        if self.kind not in (0, 1, 2) or count == 0:
            raise ValueError('Unsupported curve encoding')
        stride = 2 << self.kind
        self.bytes = 4 + stride * count
        if offset + self.bytes > len(data):
            raise ValueError('Curve block bounds')
        layout = ('<Bb', '<Hh', '<Ii')[self.kind]
        accumulator = 0
        for index in range(count):
            run, delta = struct.unpack_from(layout, data, offset + 4 + stride * index)
            # The original handlers keep the run counter in an unsigned halfword.
            run &= 0xffff
            if run == 0:
                raise ValueError('Zero-length curve run needs native freeze handling')
            self.starts.append(self.frames)
            self.values.append(accumulator)
            self.deltas.append(delta)
            self.lengths.append(run)
            self.frames += run
            accumulator = signed32(accumulator + delta * run)
        self.final = accumulator

    def value_int(self, frame):
        if not isinstance(frame, int) or frame < 0:
            raise ValueError('Nonnegative integer animation tick required')
        if self.constant is not None:
            return self.constant
        if frame >= self.frames:
            return self.final
        index = bisect_right(self.starts, frame) - 1
        steps = frame - self.starts[index] + 1
        return signed32(self.values[index] + steps * self.deltas[index])

    def value(self, frame):
        return self.value_int(frame) / 4096.0
