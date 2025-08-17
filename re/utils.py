import tempfile
import subprocess
from pathlib import Path

def assemble(code):
    """
    Assemble `code` (a string) with NASM, return the corresponding binary
    """
    with tempfile.TemporaryDirectory() as temp_dir:
        temp_path = Path(temp_dir)
        input_file = temp_path / "input.asm"
        output_file = temp_path / "output.bin"

        input_file.write_text(code)

        subprocess.run([
            "nasm", "-f", "bin",
            str(input_file), "-o", str(output_file)
        ], check=True)

        return bytearray(output_file.read_bytes())


DOS_8x8_FONT = {
    '0': [60, 102, 110, 118, 102, 102, 60, 0],
    '1': [24, 56, 24, 24, 24, 24, 126, 0],
    '2': [60, 102, 6, 12, 48, 96, 126, 0],
    '3': [60, 102, 6, 28, 6, 102, 60, 0],
    '4': [12, 28, 44, 76, 126, 12, 12, 0],
    '5': [126, 96, 124, 6, 6, 102, 60, 0],
    '6': [60, 102, 96, 124, 102, 102, 60, 0],
    '7': [126, 6, 12, 24, 48, 48, 48, 0],
    '8': [60, 102, 102, 60, 102, 102, 60, 0],
    '9': [60, 102, 102, 62, 6, 102, 60, 0],
    'A': [60, 102, 102, 102, 126, 102, 102, 0],
    'B': [124, 102, 102, 124, 102, 102, 124, 0],
    'C': [60, 102, 96, 96, 96, 102, 60, 0],
    'D': [120, 108, 102, 102, 102, 108, 120, 0],
    'E': [126, 96, 96, 120, 96, 96, 126, 0],
    'F': [126, 96, 96, 120, 96, 96, 96, 0],
    'G': [60, 102, 96, 96, 110, 102, 60, 0],
    'H': [102, 102, 102, 126, 102, 102, 102, 0],
    'I': [126, 24, 24, 24, 24, 24, 126, 0],
    'J': [30, 12, 12, 12, 12, 108, 56, 0],
    'K': [102, 108, 120, 112, 120, 108, 102, 0],
    'L': [96, 96, 96, 96, 96, 96, 126, 0],
    'M': [99, 119, 127, 107, 99, 99, 99, 0],
    'N': [102, 118, 126, 110, 102, 102, 102, 0],
    'O': [60, 102, 102, 102, 102, 102, 60, 0],
    'P': [124, 102, 102, 124, 96, 96, 96, 0],
    'Q': [60, 102, 102, 102, 106, 108, 62, 0],
    'R': [124, 102, 102, 124, 120, 108, 102, 0],
    'S': [60, 102, 96, 60, 6, 102, 60, 0],
    'T': [126, 24, 24, 24, 24, 24, 24, 0],
    'U': [102, 102, 102, 102, 102, 102, 60, 0],
    'V': [102, 102, 102, 102, 102, 60, 24, 0],
    'W': [99, 99, 99, 107, 127, 119, 99, 0],
    'X': [102, 102, 60, 24, 60, 102, 102, 0],
    'Y': [102, 102, 102, 60, 24, 24, 24, 0],
    'Z': [126, 6, 12, 24, 48, 96, 126, 0],
    'x': [0, 0, 102, 60, 24, 60, 102, 0],
}


def print_character(pixels, char, x, y, color):
    if char.upper() in DOS_8x8_FONT:
        for row in range(8):
            for bit in range(8):
                char_row = DOS_8x8_FONT[char.upper()][row]
                if char_row & (1 << (7 - bit)):
                    pixels[x + bit, y + row] = color


def print_string(pixels, string, x, y, color):
    for i in range(len(string)):
        print_character(pixels, string[i], x + i*8, y, color)


def vga_to_rgb(r, g, b):
    """
    VGA color components are 6 bits (0-63 range).
    This function maps them to a 0-255 range.
    """
    m = lambda x: int(float(x) / 63.0 * 255.0)
    return (m(r), m(g), m(b))


def draw_palette(pixels, label, x, y, margin, palette_data):
    for i in range(256):
        offset = i * 3
        r = palette_data[offset]
        g = palette_data[offset + 1]
        b = palette_data[offset + 2]
        for j in range(10):
            pixels[x + i + margin, y + j] = vga_to_rgb(r, g, b)
    print_string(pixels, label, 0, y + 1, (0,0,0))


if __name__ == '__main__':
    pass
