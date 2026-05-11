---
tags: #asm #registers #real-mode #beginner
created: 2026-05-11
---

# CPU Registers (Real Mode)

A **register** is a small storage slot inside the CPU. Think of it like a super-fast variable. In real mode (16-bit), you have these:

## The Four General-Purpose Registers

| Register | Full Name | Common Use |
|----------|-----------|------------|
| `ax` | Accumulator | Math, function return values |
| `bx` | Base | General purpose, addressing |
| `cx` | Counter | Loops (how many times to repeat) |
| `dx` | Data | I/O operations, math |

Each can be split into high and low bytes:

| 16-bit | High 8-bit | Low 8-bit |
|--------|------------|-----------|
| `ax` | `ah` | `al` |
| `bx` | `bh` | `bl` |
| `cx` | `ch` | `cl` |
| `dx` | `dh` | `dl` |

## The Pointer Registers

| Register | Name | What it points to |
|----------|------|-------------------|
| `sp` | Stack Pointer | Top of the stack (where `push`/`pop` work) |
| `bp` | Base Pointer | Base of the current function's stack frame |

## Index Registers

| Register | Name | Common Use |
|----------|------|------------|
| `si` | Source Index | Reading from memory (source) |
| `di` | Destination Index | Writing to memory (destination) |

## Segment Registers

| Register | Purpose |
|----------|---------|
| `cs` | Code Segment — where your code lives |
| `ds` | Data Segment — where your data lives |
| `es` | Extra Segment — free to use for anything |
| `ss` | Stack Segment — where the stack is |

## The Instruction Pointer

| Register | Name | What it does |
|----------|------|--------------|
| `ip` | Instruction Pointer | Address of the **next** instruction to execute (you can't touch this directly) |

## Quick Examples

```nasm
mov ax, 42          ; ax = 42
mov al, 0x41        ; al = 65 (ASCII 'A'), ah unchanged
mov bx, ax          ; bx = ax
mov sp, 0x7C00      ; stack pointer = 0x7C00 (where boot sector lives)
```

## Real Mode = 16-bit

In real mode, all registers are 16 bits. You can't use `rax`, `rsi`, etc. (those are 64-bit, only available in long mode). Everything is `ax`, `bx`, `cx`, `dx`, `si`, `di`, etc.

---

🔗 [[instructions]] — MOV, ADD, and other instructions
🔗 [[bios-interrupts]] — using registers to call BIOS functions
🔗 [[memory-layout]] — how real mode addresses work