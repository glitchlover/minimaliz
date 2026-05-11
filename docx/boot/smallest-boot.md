---
tags: #boot #minimal #beginner #copy-paste
created: 2026-05-11
---

# The Smallest Boot Sector

Here it is. The absolute minimum code that boots and does nothing.

## The Code

```nasm
; src/boot/boot.asm
; The smallest possible boot sector. It loads, runs, and does nothing.
jmp $
times 510-($-$$) db 0
db 0x55, 0xAA
```

5 lines. That's it.

## What It Does

1. **`jmp $`** — jump to itself (infinite loop)
2. **`times 510-($-$$) db 0`** — fill bytes 2-509 with zeros (padding)
3. **`db 0x55, 0xAA`** — the boot signature (bytes 510-511)

When you assemble this with NASM and boot it in QEMU, the BIOS loads it at `0x7C00`, checks the signature, and starts executing at `0x7C00`. Your CPU jumps to `jmp $` and... loops forever.

You won't see anything on screen. The boot sector runs, but it doesn't touch the display. It just sits there.

## How to Run

```bash
nasm -f bin src/boot/boot.asm -o dist/boot.bin
qemu-system-x86_64 -drive file=dist/boot.bin,format=raw,if=ide -nographic
```

Or with Make:
```bash
make build   # assemble
make run     # boot in QEMU
make clean   # delete dist/
```

## Adding Your First Output

The smallest step after `jmp $` is printing a character:

```nasm
; Set up teletype mode (INT 0x10, AH=0x0E)
mov ah, 0x0E
mov al, 'H'
int 0x10

jmp $                   ; then loop forever
times 510-($-$$) db 0
db 0x55, 0xAA
```

This prints `H` on screen, then loops. The next note in this area covers this in detail.

## Files in This Project

- `src/boot/boot.asm` — your boot sector source
- `dist/boot.bin` — assembled output (512 bytes)
- `Makefile` — automates build and run

---

🔗 [[boot-sector-anatomy]] — what's inside the 512 bytes
🔗 [[first-instruction-jmp]] — understanding `jmp $`
🔗 [[asm/print-character]] — print 'H' to the screen