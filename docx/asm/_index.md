---
tags: #asm #index #navigation
created: 2026-05-11
---

# asm — x86 Assembly for Bare Metal

> Writing assembly that runs without an operating system. No Linux syscalls, no Windows API — just the CPU and the BIOS.

## 📚 Notes

- [[registers]] — what the CPU can hold (16-bit real mode)
- [[instructions]] — MOV, ADD, CMP, JMP and friends
- [[bios-interrupts]] — asking the BIOS to do things (print, read disk)
- [[print-character]] — the INT 0x10 teletype mode, first output
- [[memory-layout]] — how memory is organized in real mode
- [[conditions]] — making decisions with FLAGS, JE, JNE, etc.
- [[modular-asm]] — splitting code across multiple `.asm` files

## 🎯 Core Skill

In real mode, you have no `printf()`, no `syscall`, no OS. The only way to interact with hardware is through **BIOS interrupts** — special instructions that ask the BIOS firmware to do things for you.

The most important interrupt for output is **INT 0x10** (video services).

## 🔗 Related

- [[boot/_index|boot]] — where your assembly starts executing
- [[build/_index|build]] — assemble with NASM, boot with QEMU