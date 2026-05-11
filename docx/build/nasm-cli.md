---
tags: #build #nasm #assembler
created: 2026-05-11
---

# NASM CLI

**NASM** (Netwide Assembler) converts your `.asm` text into a raw binary file. No headers, no format — just bytes.

## Basic Command

```bash
nasm -f bin src/boot/boot.asm -o dist/boot.bin
```

| Flag | What it does |
|------|--------------|
| `-f bin` | Output format = raw binary (no ELF, no PE, just bytes) |
| `src/boot/boot.asm` | Input file |
| `-o dist/boot.bin` | Output file |

## Format Flags

| Format | Use case |
|--------|----------|
| `-f bin` | Boot sectors, bare metal (raw bytes) |
| `-f elf64` | Linux executables (64-bit) |
| `-f win64` | Windows executables (64-bit) |

For this project, **always use `-f bin`** — the CPU doesn't understand ELF or PE, it only understands raw machine code.

## Useful NASM Flags

| Flag | What it does |
|------|--------------|
| `-Worphan-labels` | Warn if a label is on a line by itself (likely missing `:`) |
| `-O0` | Zero optimization (good for debugging, shows exactly what you wrote) |
| `-l boot.lst` | Generate a listing file (shows address + hex for each line) |
| `-g` | Include debug info (for later use with GDB) |

## Example with Warnings

```bash
nasm -f bin -Worphan-labels -O0 src/boot/boot.asm -o dist/boot.bin
```

## Checking Output

```bash
xxd dist/boot.bin        # show hex dump
xxd -l 16 dist/boot.bin # first 16 bytes only
ls -l dist/boot.bin     # should be exactly 512 bytes for a boot sector
```

The listing file shows how each instruction maps to bytes:

```bash
nasm -f bin -l boot.lst src/boot/boot.asm -o dist/boot.bin
cat boot.lst
```

## Common Errors

| Error | Cause | Fix |
|-------|-------|-----|
| `error: label or instruction not recognized` | Typo or wrong syntax | Check instruction spelling |
| `warning: label alone on line` | Label missing `:` | Add `:` to label (e.g., `.loop:`) |
| `phase error` | Forward reference too complex | Avoid forward jumps or use `jmp short` |

## The `$` and `$$` Symbols

NASM provides these automatically inside a file:

- `$` = current position (where the next byte goes)
- `$$` = start of current section

```nasm
times 510-($-$$) db 0   ; fill from here to byte 510 with zeros
```

---

🔗 [[qemu-cli]] — boot the binary you just assembled
🔗 [[makefile-basics]] — automate with Make