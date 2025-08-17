# /// script
# requires-python = ">=3.13"
# dependencies = [
#   "capstone==5.0.6",
# ]
# ///

from dataclasses import dataclass
from collections import OrderedDict
from enum import Enum
from capstone import *
import re
import sys
import os

class Style(Enum):
    NASM = 1
    TASM = 2

STYLE = Style.NASM

@dataclass(repr=False)
class JumpCallDestination:
    type: str
    addr: int

    def label(self):
        prefix = 'unknown'
        if self.type == 'call':
            prefix = 'FUNC'
        else:
            prefix = 'LABL'
        return f"{prefix}_{self.addr:04x}:"

    def __repr__(self):
        return f"{self.type} to 0x{self.addr:04x}"

@dataclass(repr=False)
class DataLabel:
    type: str
    addr: int

    def label(self):
        return f"D{self.type}_{self.addr:04x}:"

    def label_no_colon(self):
        return f"D{self.type}_{self.addr:04x}"

    def __repr__(self):
        return self.label()

STRING_INSTRUCTIONS_FIXES = \
{r'^\s*(rep )?(stosb|stosw)\s+(?:byte|word) ptr es:\[di\], (?:al|ax)$': r'\1\2',
 r'^\s*(rep )?(lodsb|lodsw|lodsd)\s+(?:al|ax|eax), (?:byte|word|dword) ptr \[si\]$': r'\1\2',
 r'^\s*(rep )?(movsb|movsw)\s+(?:byte|word) ptr es:\[di\], (?:byte|word) ptr \[si\]$': r'\1\2',}

def get_data_type(op_str):
    m = re.search(r'(byte|word|dword) ptr', op_str)
    result = 'B'
    if(m):
        t = m.group(1)
        if t in ['byte', 'word', 'dword']:
            return t[0].upper()
    return result

if __name__ == '__main__':

    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <filename> <max_disasm_bytes>")
        print("""
Disassemble at most <max_disasm_bytes> from <filename>.
Everything past <max_disasm_bytes> is assumed to be data.
Only (kind of) works with DOS .com files.""")
        sys.exit(1)

    input_filename = sys.argv[1]
    max_disasm_bytes = sys.argv[2]

    if not os.path.isfile(input_filename):
        print(f"Error: File '{input_filename}' does not exist.")
        sys.exit(1)

    try:
        max_disasm_bytes = int(max_disasm_bytes)
        if max_disasm_bytes < 0:
            raise ValueError("The integer must be >= 0.")
    except ValueError:
        print(f"Error: The second argument '{max_disasm_bytes}' must be an positive integer. If zero, the whole file will be disassembled.")
        sys.exit(1)

    with open(input_filename, 'rb') as f:
        binary_data = f.read()

    data_start = max_disasm_bytes + 1
    data_end = len(binary_data) - 1

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    if STYLE == Style.TASM:
        md.syntax = CS_OPT_SYNTAX_MASM

    total_bytes_disassembled = 0
    instructions = OrderedDict()
    jump_call_dests = OrderedDict()
    data_labels = OrderedDict()

    for insn in md.disasm(binary_data, 0x100):
        op = None
        instruction_string = f"{insn.mnemonic}\t{insn.op_str}"

        for op in insn.operands:
            if op.type == CS_OP_MEM and op.mem.disp != 0:
                addr = op.mem.disp
                if data_start <= (addr - 0x100) <= data_end:
                    label = DataLabel(get_data_type(insn.op_str), addr)
                    if addr not in data_labels:
                        data_labels[addr] = [label]
                    else:
                        labels = [l for l in data_labels[addr]]
                        if label not in labels:
                            data_labels[addr].append(label)
                    addr_hex = f"{addr:x}"
                    instruction_string = re.sub(rf"(0x0*{addr_hex})|(0*{addr_hex}h)", label.label_no_colon(), instruction_string)

        for instruction_r, fix_r in STRING_INSTRUCTIONS_FIXES.items():
            if re.match(instruction_r, instruction_string):
                instruction_string = re.sub(instruction_r, fix_r, instruction_string)
                break

        if STYLE == Style.NASM:
            instruction_string = re.sub(r'^(.*)(byte|word) ptr(.*)$', r'\1\2\3', instruction_string)

        if STYLE == Style.TASM:
            instruction_string = re.sub(r'^(.*)(byte|word) ptr (\[.*)$', r'\1\2 ptr ds:\3', instruction_string)

        if len(insn.operands) > 0:
            op = insn.operands[0]

        if insn.mnemonic.startswith('j') or insn.mnemonic == 'loop' or insn.mnemonic == 'call':
            if insn.mnemonic == 'call':
                dest_type = 'call';
            elif insn.mnemonic.startswith('j'):
                dest_type = 'jump';
            elif insn.mnemonic == 'loop':
                dest_type = 'loop';
            else:
                dest_type = 'unknown'
            if op.type == CS_OP_IMM:
                dest_addr = op.imm
                dest = JumpCallDestination(dest_type, dest_addr)
                if dest_addr not in jump_call_dests:
                    jump_call_dests[dest_addr] = [dest]
                else:
                    types = [d.type for d in jump_call_dests[dest_addr]]
                    if dest_type not in types:
                        jump_call_dests[dest_addr].append(dest)

            if dest_type == 'call':
                instruction_string = f"call FUNC_{dest_addr:04x}"

            if dest_type == 'jump' or dest_type == 'loop':
                instruction_string = f"{insn.mnemonic} LABL_{dest_addr:04x}"
                if dest_type == 'jump' and insn.size == 2:  # short jump
                    instruction_string = re.sub(r'\s', ' short ', instruction_string, count=1)

        # Capstone disassembles these wrong, despite CS_MODE_16
        if 'cwde' in instruction_string and insn.bytes == bytearray(b'\x98'):
            instruction_string = re.sub(r'cwde', 'cbw', instruction_string)
        if 'cdq' in instruction_string and insn.bytes == bytearray(b'\x99'):
            instruction_string = re.sub(r'cdq', 'cwd', instruction_string)

        if os.getenv("DEBUG"):
            insn_bytes = " ".join(f"{b:02x}" for b in insn.bytes)
            instruction_string = f"{insn.address:04x}\t{insn_bytes}\t{instruction_string}"
        instructions[insn.address] = instruction_string.rstrip()
        total_bytes_disassembled += insn.size

        if total_bytes_disassembled > max_disasm_bytes and max_disasm_bytes != 0:
            break

    if STYLE == Style.TASM:
        print('.model tiny')
        print('.code')
        print('.386')
    if STYLE == Style.NASM:
        print('BITS 16')
    print('org 100h')
    print()
    print('start:')
    # instructions
    for addr, instruction in instructions.items():
        if addr in jump_call_dests:
            for dest in jump_call_dests[addr]:
                print(dest.label())
        print("\t", instruction)

    print()
    print('; ### data')
    print()
    i = data_start
    while i <= data_end:
        addr = i + 0x100
        if addr in data_labels:
            print()
            for label in data_labels[addr]:
                print(label)
        hex_byte = f"0x{binary_data[i]:02x}"
        if STYLE == Style.TASM:
            hex_byte = f"{hex_byte[2:]}h"
            if hex_byte[0] in 'abcdef':
                hex_byte = '0' + hex_byte
        print(f"\tdb {hex_byte}")
        i = i + 1

    if STYLE == Style.TASM:
        print('END start')
