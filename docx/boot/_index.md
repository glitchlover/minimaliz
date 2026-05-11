---
tags: #boot #index #navigation
created: 2026-05-11
---

# Boot — How the PC Powers On

> This area covers the first 512 bytes your code ever runs on a real PC.

## 📚 Notes

- [[boot-sector-anatomy]] — what's inside the 512-byte boot sector
- [[boot-signature]] — the magic bytes that make BIOS trust your code
- [[bios-loading-process]] — what happens between pressing power and your `jmp $`
- [[first-instruction-jmp]] — why every OS starts with an infinite loop
- [[smallest-boot]] — the absolute minimum: 2 lines of code that actually boot

## 🔗 Related

- [[asm/_index|asm]] — once you understand boot, learn to write assembly for it
- [[build/_index|build]] — assemble `.asm` → `.bin` with NASM