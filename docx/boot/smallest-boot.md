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
qemu-system-x86_64 dist/boot.bin -nographic

Or with Make:
```bash
make build   # assemble
make run     # boot in QEMU
make clean   # delete dist/
```

## Adding Output

The smallest step after `jmp $` is printing characters using BIOS interrupt 0x10:

```nasm
; print 'OK'
mov ah, 0x0e ; teletype mode
mov al, 'O'
int 0x10

mov ah, 0x0e
mov al, 'K'
int 0x10

; print new line (CR + LF)
mov ah, 0x0e
mov al, 13
int 0x10

mov ah, 0x0e
mov al, 10
int 0x10

; print A-Z using a loop
mov ah, 0x0e
mov al, 'A'
int 0x10
loop:
  inc al
  cmp al, 'Z' + 1
  je exit
  int 0x10
  jmp loop

exit: 
  jmp $                   ; then loop forever
times 510-($-$$) db 0
db 0x55, 0xAA
```

This prints:
```
OK
ABCDEFGHIJKLMNOPQRSTUVWXYZ
```

The next note covers this in detail.

## Files in This Project

- `src/boot/boot.asm` — your boot sector source (prints OK + A-Z)
- `dist/boot.bin` — assembled output (512 bytes)
- `Makefile` — automates build and run

---

🔗 [[boot-sector-anatomy]] — what's inside the 512 bytes
🔗 [[first-instruction-jmp]] — understanding `jmp $`
🔗 [[asm/print-character]] — detailed INT 0x10 teletype mode
🔗 [[asm/conditions]] — the loop used for A-Z