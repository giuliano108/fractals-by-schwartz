#!/usr/bin/env python3
# /// script
# requires-python = ">=3.13"
# dependencies = [
#     "pillow>=11.3.0",
#     "numpy",
# ]
# ///

import numpy as np; np.seterr(over='ignore')
from PIL import Image
import os
import random
from math import sin, pi, ceil


def gen_palette():
    f = lambda t: ceil(sin(t*2*pi/255+pi/2)*31+32);
    palette = bytearray(256*3)
    for i in range(256):
        palette[i*3 + 0] = f(i)
        palette[i*3 + 1] = f(i+63*3+32)
        palette[i*3 + 2] = f(i+63*3)
    return palette


def ror(x, bits):
    if type(x) == np.uint16:
        bits = bits % 16
        return np.uint16((x >> bits) | (x << (16 - bits)))
    else:
        raise RuntimeError('not implemented')

def rol(x, bits):
    if type(x) == np.uint16:
        bits = bits % 16
        return np.uint16((x << bits) | (x >> (16 - bits)))
    else:
        raise RuntimeError('not implemented')


def uint_to_int(x, bits):
    threshold = 2**(bits-1) - 1
    if x > threshold:
        return x - 2**bits
    else:
        return x


def make_rng(which):
    if which == 'schwartz':
        a, b, c = (np.uint16(0), np.uint16(0), np.uint16(0))
        def rng():
            nonlocal a, b, c
            a = rol(a + b, b & 0xff)
            b = ror(b + 0x1234, 1)
            r = a + c
            c -= 1
            return uint_to_int(int(r), 16)
    elif which == 'python':
        def rng():
            return random.randint(-32768,32767)
    else:
        raise RuntimeError('not implemented')
    return rng


if __name__ == '__main__':
    w = 320
    h = 200*4
    rng = make_rng('schwartz')
    pixels = bytearray(w*h)

    i = w*2
    while i < w*h:
        r = (rng() // 2**12) + 1
        carryover = (pixels[i - w] + pixels[i - w + 1]) // 2
        pixels[i] = (r + carryover) % 256
        i += 1

    palette_data = gen_palette()

    img = Image.new('P', (w, h))
    img.putpalette([int(float(c) / 63.0 * 255.0) for c in palette_data])
    img_pixels = img.load()

    for y in range(h):
        for x in range(w):
            img_pixels[x,y] = pixels[x+y*w]

    img.resize((img.width * 2, img.height * 2), resample=Image.NEAREST)
    if os.getenv("SAVEPNG"):
        img.save('stone_reimplemented.png')
    else:
        img.show()
