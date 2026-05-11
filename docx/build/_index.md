---
tags: #build #index #navigation
created: 2026-05-11
---

# build — Toolchain Reference

> Assembling `.asm` → `.bin` → running in QEMU. Every command you'll need.

## 📚 Notes

- [[nasm-cli]] — NASM command line: assemble `.asm` to raw binary
- [[qemu-cli]] — QEMU command line: boot your `.bin` in an emulator
- [[makefile-basics]] — Make: automate build + run
- [[docker-buildenv]] — Docker: set up your build environment once

## 🛠️ Tools

| Tool | Purpose |
|------|---------|
| **NASM** | Assembler — converts `.asm` text → `.bin` binary |
| **QEMU** | Emulator — runs your boot sector like real hardware |
| **Make** | Build automation — runs shell commands from a file |
| **Docker** | Container — reproducible build environment |

## Quick Commands

```bash
# Assemble
nasm -f bin src/boot/boot.asm -o dist/boot.bin

# Boot in QEMU
qemu-system-x86_64 -drive file=dist/boot.bin,format=raw,if=ide -boot c -nographic

# Or use Make (from project root)
make build && make run
```

## 🔗 Related

- [[asm/_index|asm]] — what assembly instructions mean
- [[boot/_index|boot]] — what the boot sector does