#!/usr/bin/env python3
# /// script
# requires-python = ">=3.13"
# dependencies = [
#     "pillow>=11.3.0",
# ]
# ///

from PIL import Image
from pathlib import Path

from utils import draw_palette, print_string

palette_data = Path('stone-palette.bin').read_bytes()


margin_left = 8*5
curves_padding = 2
img = Image.new('RGB', (256 + margin_left, 10 + (64+curves_padding)*3 ), color = 'white')
pixels = img.load()

draw_palette(pixels, 'STONE', 0, 0, margin_left, palette_data)

components = ('R', 'G', 'B')
component_colors = ((255,0,0), (0,255,0), (0,0,255))
for i in range(len(components)):
    y = 10 + i * (64+curves_padding)
    print_string(pixels, components[i], 0, y + 32, (0,0,0))
    for j in range(256):
        pixels[margin_left + j, y + (64 - palette_data[j*3+i])] = component_colors[i]

img.resize((img.width * 4, img.height * 4), resample=Image.NEAREST).save('stone-palette.png')
