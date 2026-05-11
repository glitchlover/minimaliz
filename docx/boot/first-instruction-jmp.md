---
tags: #boot #jmp #infinite-loop #beginner
created: 2026-05-11
---

# First Instruction — `jmp $`

The most common first instruction in any boot sector is `jmp $`. Here's what that means and why it's used.

## Breaking It Down

```
jmp  = jump (go to another address)
$    = the current position in the code
```

So `jmp $` means "jump to where I am now" — an infinite loop. The CPU fetches the instruction, executes it, moves to the next instruction — which is `jmp $` again. Forever.

## Why Not `halt`?

You could use `hlt` (halt the CPU until an interrupt). But `jmp $` is better during development because:
- The CPU stays alive, responding to interrupts
- You can see the effect of your boot sector loading (e.g., a flashing cursor)
- It's the universal "I'm here but not done yet" placeholder

## How It Looks in Memory

```
Address    Hex        Instruction
0x7C00     EB FE      jmp short 0x7C00
```

`EB` is the opcode for `jmp short`, `FE` is the relative offset (jump -2 bytes, i.e., to itself).

## First Stage vs. Full Bootloader

A real bootloader usually does this in stages:

```nasm
; Stage 1: simple stub
jmp stage1_start
times 510-($-$$) db 0
db 0x55, 0xAA

stage1_start:
    ; Do minimal setup, then load stage 2
    jmp $            ; halt here until stage 2 is loaded
```

The `jmp $` at the start is your stage 1. It loads stage 2, which does the real work (like loading a kernel from disk).

## The `$` Symbol in NASM

`$` is a special symbol meaning "current address". So:
- `$ - label` = offset from label to here (useful for measuring sizes)
- `$` alone = "right here"

```nasm
jmp $        ; jump to this same address (loop forever)
times 510-($-$$) db 0   ; fill from current position to 510 bytes with zeros
```

`$$` means "start of current section". So `$-$$` is "bytes used so far".

---

🔗 [[boot-sector-anatomy]] — what's in the 512 bytes
🔗 [[boot-signature]] — the bytes at the end
🔗 [[smallest-boot]] — the complete minimal boot sector