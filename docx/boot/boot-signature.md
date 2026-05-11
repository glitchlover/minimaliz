---
tags: #boot #signature #bios
created: 2026-05-11
---

# The Boot Signature — `0x55 0xAA`

Every valid boot sector ends with these two bytes: `0x55` then `0xAA` (in that order, at bytes 510 and 511).

## Why It Exists

The BIOS doesn't read the entire 512 bytes and analyze them. It just checks the last two bytes. If they match `0x55 0xAA`, it assumes the sector is a valid boot sector and jumps to byte 0.

If they don't match — the BIOS says "this isn't bootable" and moves to the next device.

## In NASM

```nasm
db 0x55, 0xAA
; or equivalently:
dw 0xAA55          ; Note: little-endian, so 0x55 0xAA in memory
```

Both produce the same bytes. The `db` version is clearer about what's happening.

## Common Mistake

```nasm
; WRONG — swap the bytes
db 0xAA, 0x55      ; BIOS says "not bootable"
```

The order matters. It's always `0x55` first, then `0xAA`.

## What "Valid" Actually Means

The BIOS:
1. Reads 512 bytes from the boot device
2. Checks bytes 510-511 = `0x55 0xAA`
3. If yes: `jmp 0x0000:0x7C00` (load and execute)
4. If no: try next boot device or halt

That's the entire validation process. No checksums, no headers, no magic — just two bytes at the end.

---

🔗 [[boot-sector-anatomy]] — the 512-byte layout
🔗 [[bios-loading-process]] — what happens after validation