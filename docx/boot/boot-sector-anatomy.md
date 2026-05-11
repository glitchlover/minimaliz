---
tags: #boot #anatomy #beginner
created: 2026-05-11
---

# Boot Sector Anatomy

A **boot sector** is the first 512 bytes of a storage device (floppy, hard drive, USB). When your PC powers on, the BIOS reads these 512 bytes and runs whatever code is inside.

## What's Inside

```
Byte 0          — The very first instruction (where execution starts)
Byte 1-509      — Your program (code + data)
Byte 510        — 0x55 (part of the boot signature)
Byte 511        — 0xAA (part of the boot signature)
```

That's it. 512 bytes total. Your whole OS starts here.

## What It Looks Like in Code

```nasm
jmp $                   ; Byte 0-1: jump to self (infinite loop)
times 510-($-$$) db 0   ; Bytes 2-509: fill with zeros
db 0x55, 0xAA           ; Bytes 510-511: BIOS magic number
```

## Why 512?

Historical accident from floppy disks. But 512 bytes is plenty for a **bootloader** — a tiny program whose only job is to load the *real* operating system from somewhere else on the disk.

## Who's In Charge

At byte 0, the **BIOS** (Basic Input/Output System — firmware on your motherboard) is in charge. It's running in **real mode** — a 16-bit mode with 1 MB of addressable memory and no memory protection.

Your boot sector gets loaded at address `0x7C00` and executed. That's the only guarantee the BIOS gives you.

## The Two Jobs of a Boot Sector

1. **Fit in 512 bytes** — really small, can't do much
2. **End with `0x55 0xAA`** — otherwise BIOS ignores it

Everything else (loading a kernel, printing text, reading keyboard) is optional. The smallest boot sector does nothing but loop forever.

---

🔗 [[first-instruction-jmp]] — understanding that `jmp $`
🔗 [[boot-signature]] — why `0x55 0xAA` matters
🔗 [[smallest-boot]] — copy-paste ready minimal boot sector