#!/usr/bin/env python3
import sys
import os

CONTEXT_BYTES = 1  # Number of context bytes to show before/after differences

def compare_binary_files(file1, file2):
    # Get file sizes and determine the smaller one
    size1 = os.path.getsize(file1)
    size2 = os.path.getsize(file2)
    process_size = min(size1, size2)

    # Read entire files into memory for random access
    with open(file1, 'rb') as f1, open(file2, 'rb') as f2:
        data1 = f1.read(process_size)
        data2 = f2.read(process_size)

    offset = 0
    while offset < process_size:
        if data1[offset] != data2[offset]:
            # Found a difference, collect the longest differing sequence
            diff_start = offset
            while offset < process_size and data1[offset] != data2[offset]:
                offset += 1
            diff_end = offset

            # Calculate context range
            context_start = max(0, diff_start - CONTEXT_BYTES)
            context_end = min(process_size, diff_end + CONTEXT_BYTES)

            # Extract bytes with context
            bytes1 = data1[context_start:context_end]
            bytes2 = data2[context_start:context_end]

            # Format output with 4-digit padded hex offset (where context starts)
            hex_offset = f"{context_start:04X}"
            hex_bytes1 = ' '.join(f"{b:02X}" for b in bytes1)
            hex_bytes2 = ' '.join(f"{b:02X}" for b in bytes2)

            print(f"{hex_offset} a: {hex_bytes1}")
            print(f"{hex_offset} b: {hex_bytes2}")
        else:
            offset += 1

def main():
    if len(sys.argv) != 3:
        print("Usage: python bindiff.py <file1> <file2>", file=sys.stderr)
        sys.exit(1)

    file1, file2 = sys.argv[1], sys.argv[2]

    if not os.path.exists(file1):
        print(f"Error: {file1} not found", file=sys.stderr)
        sys.exit(1)

    if not os.path.exists(file2):
        print(f"Error: {file2} not found", file=sys.stderr)
        sys.exit(1)

    compare_binary_files(file1, file2)

if __name__ == "__main__":
    main()
