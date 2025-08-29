#!/usr/bin/env python3
# /// script
# requires-python = ">=3.13"
# dependencies = [
#     "pillow>=11.3.0",
#     "unicorn==2.1.3",
# ]
# ///

import os
import sys

from unicorn import Uc, UcError, UC_ARCH_X86, UC_MODE_16, UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_CS, UC_X86_REG_DS, UC_X86_REG_ES, UC_X86_REG_SP, UC_X86_REG_SS, UC_X86_REG_AX

from utils import assemble, vga_to_rgb

from PIL import Image
from pathlib import Path

palette_data = Path('stone-palette.bin').read_bytes()

CODE = """
BITS 16

; generate 4 screens
mov cx, 4
screen_loop:
push cx

; screen setup
mov ax,0xa000
mov es,ax
mov di, 320*2   ; start writing pixels at line number 2
mov si, 320*200 ; generate 200 lines * 320 pixels

; original code, copied/pasted from the disassembly
LABL_0357:
	mov	ax, word [DW_10ce]  ; this is FUN_0000_0279, "inlined"
	mov	cx, word [DW_10d0]
	add	ax, cx
	rol	ax, cl
	add	cx, 0x1234
	ror	cx, 1
	mov	word [DW_10ce], ax
	mov	word [DW_10d0], cx
	add	ax, word [DW_10d2]
	dec	word [DW_10d2]

	sar	ax, 0xc
	inc	ax
	sub	dx, dx
	sub	bx, bx
	mov	dl, byte es:[di - 0x140]
	mov	bl, byte es:[di - 0x13f]
	add	bx, dx
	sar	bx, 1
	add	ax, bx
	stosb
	dec	si
	jne short LABL_0357

nop  ; this is here to trigger the hook that "captures" the screen
; check if we're at the the last screen
pop cx
push cx
cmp cx, 1
je copyskip

; copy the last 2 lines of pixels to lines 0 and 1
push ds
push es
pop ds
mov cx, 320
xchg di, si
sub si, 320*2
xor di, di
rep movsw
pop ds

copyskip:
pop cx
dec cx
jnz screen_loop

RET

DW_10ce dw 0
DW_10d0 dw 0
DW_10d2 dw 0
"""

binary = assemble(CODE)


def hook_step(uc, address, size, user_data):
    instruction = uc.mem_read(address, size)
    # Check for NOP instructions
    if instruction[0] == 0x90:
        current_screen = user_data['screen-counter']
        print(f"capturing screen {current_screen}")
        framebuffer = uc.mem_read(0xa000 << 4, 320*200)
        vga_pixels = user_data['vga-pixels']
        offset = current_screen * 320*200
        user_data['vga-pixels'][offset:offset+320*200] = framebuffer
        user_data['screen-counter'] = current_screen + 1
    # Check for RET instructions (0xC3 = near ret, 0xC2 = near ret with pop, 0xCB = far ret, 0xCA = far ret with pop)
    if instruction[0] == 0xC3:
        print(f"RET encountered at 0x{address:04x}, stopping emulation")
        uc.emu_stop()


def emulate():
    hook_state = {'screen-counter': 0,
                  'vga-pixels': bytearray(320*200*4)}

    try:
        mu = Uc(UC_ARCH_X86, UC_MODE_16)
        mu.mem_map(0, 64 * 1024)
        mu.mem_write(0, bytes(binary))
        mu.mem_map(0xa000 << 4, 65536)
        mu.reg_write(UC_X86_REG_CS, 0x0000)
        mu.reg_write(UC_X86_REG_DS, 0x0000)
        mu.reg_write(UC_X86_REG_ES, 0x0000)
        mu.reg_write(UC_X86_REG_SS, 0x0000)
        mu.reg_write(UC_X86_REG_SP, 0xFFFE)
        mu.hook_add(UC_HOOK_CODE, hook_step, hook_state)
        mu.emu_start(0, len(binary))

        return hook_state['vga-pixels']

    except UcError as e:
        print(f"ERROR: {e}")
        sys.exit(1)


img = Image.new('RGB', (320, 200*4), color = 'black')
pixels = img.load()

vga_pixels = emulate()

for y in range(200*4):
    for x in range(320):
        pixel = vga_pixels[x + y*320]
        vga_r = palette_data[pixel*3]
        vga_g = palette_data[pixel*3+1]
        vga_b = palette_data[pixel*3+2]
        color = vga_to_rgb(vga_r, vga_g, vga_b)
        pixels[x,y] = color

    img.resize((img.width * 2, img.height * 2), resample=Image.NEAREST)
    if os.getenv("SAVEPNG"):
        img.save('stone_emulated.png')
    else:
        img.show()
