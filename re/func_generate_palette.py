#!/usr/bin/env python3
# /// script
# requires-python = ">=3.13"
# dependencies = [
#     "pillow>=11.3.0",
#     "unicorn==2.1.3",
# ]
# ///

import sys

from PIL import Image
from unicorn import Uc, UcError, UC_ARCH_X86, UC_MODE_16, UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_BX, UC_X86_REG_CS, UC_X86_REG_DS, UC_X86_REG_ES, UC_X86_REG_SS

from utils import assemble, draw_palette
from pathlib import Path


SEEDS = (
    0xfff, # @ 0x01c4, @ 0x0628, @ 0x07bc
    0xf, # @ 0x0391
    0x423, # @ 0x03a0
    0, # @ 0x04a4
    0x310, # @ 0x06de
    # 8 palette seeds array @ 0x0adb, referenced @ 0x6fa
    0xf1,
    0xf21,
    0x1f,
    0x101,
    0x10,
    0x100,
    0x103,
    0x2f0,
)

CODE = """
BITS 16

FUNC_0811:
	 push	es
	 push	ds
	 pop	es
	 mov	di, word [DW_0a8e]
	 xchg	word [DW_0a8c], di
	 mov	word [DW_0a8e], di
	 sub	ch, ch
LABL_0822:
	 mov	al, ch
	 mov	cl, bl
	 and	cl, 0xf
	 shr	al, cl
	 mov	ah, ch
	 mov	cl, bl
	 shr	cl, 4
	 shr	ah, cl
	 and	ax, 0x3f3f
	 stosw
	 mov	al, ch
	 mov	cl, bh
	 shr	al, cl
	 and	al, 0x3f
	 stosb
	 dec	ch
	 jne short LABL_0822
	 mov	ax, 0xa000
	 mov	es, ax
	 pop	es
	 ret

palette1: times 256*3 db 0
palette2: times 256*3 db 0

DW_0a8c dw palette1
DW_0a8e dw palette2
"""

binary = assemble(CODE)


def hook_ret(uc, address, size, user_data):
    instruction = uc.mem_read(address, size)
    # Check for RET instructions (0xC3 = near ret, 0xC2 = near ret with pop, 0xCB = far ret, 0xCA = far ret with pop)
    if instruction[0] == 0xC3:
        print(f"RET encountered at 0x{address:04x}, stopping emulation")
        uc.emu_stop()


def emulate(seed):
    try:
        mu = Uc(UC_ARCH_X86, UC_MODE_16)
        mu.mem_map(0, 64 * 1024)
        mu.mem_write(0, bytes(binary))
        mu.reg_write(UC_X86_REG_CS, 0x0000)
        mu.reg_write(UC_X86_REG_DS, 0x0000)
        mu.reg_write(UC_X86_REG_ES, 0x0000)
        mu.reg_write(UC_X86_REG_SS, 0x0000)
        mu.reg_write(UC_X86_REG_BX, seed)
        mu.hook_add(UC_HOOK_CODE, hook_ret)
        mu.emu_start(0, len(binary))
        print(f"BX: 0x{mu.reg_read(UC_X86_REG_BX):04x}")
        palette_address = 0x3b
        palette_data = mu.mem_read(palette_address, 256*3)
        return palette_data

    except UcError as e:
        print(f"ERROR: {e}")
        sys.exit(1)


margin = 8*5
img = Image.new('RGB', (256 + margin, 10 * len(SEEDS)), color = 'white')
pixels = img.load()

for i in range(len(SEEDS)):
    seed = SEEDS[i]
    label = f"{seed:04x}"
    palette_data=emulate(seed)
    draw_palette(pixels, label, 0, i*10, margin, palette_data)

img.resize((img.width * 4, img.height * 4), resample=Image.NEAREST).save('palettes.png')
