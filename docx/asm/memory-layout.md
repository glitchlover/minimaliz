---
tags: #asm #memory #real-mode #beginner
created: 2026-05-11
---

# Memory Layout in Real Mode

Real mode uses **segment:offset** addresses. Understanding how these work is key to knowing where your code lives and where to put data.

## Segment:Offset — The Basics

An address in real mode is written as `segment:offset`. To get the physical address:

```
physical_address = segment * 16 + offset
```

This gives you a 20-bit address — enough to reach 1 MB of memory (2^20 = 1,048,576 bytes).

## Example

```
0x07C0:0x0000
  = (0x07C0 * 16) + 0x0000
  = 0x07C00 + 0
  = 0x07C00
```

Your boot sector lives at `0x07C0:0x0000` = `0x07C00`, which is the physical address 0x07C00.

## Key Memory Regions

```
0x00000 - 0x003FF   Interrupt Vector Table (256 interrupt handlers)
0x00400 - 0x004FF   BIOS Data Area (keyboard buffer, disk params)
0x00500 - 0x07BFF   Free RAM (your code can use this)
0x07C00 - 0x07DFF   BOOT SECTOR (loaded here by BIOS)
0x07E00 - 0x9FFFF   Free RAM (heap, stack)
0xA0000 - 0xBFFFF   Video RAM (VRAM) — graphics memory
0xC0000 - 0xFFFFF   BIOS ROM (firmware, device ROMs)
```

## The Stack

The stack grows **downward** (toward lower addresses) and lives in free RAM. By default, it's somewhere above your boot sector.

```nasm
mov sp, 0x7C00      ; set stack pointer just below the boot sector
push ax              ; sp -= 2, then write ax at [sp]
pop bx              ; read from [sp] into bx, then sp += 2
```

## Where to Put Your Data

Your boot sector is only 512 bytes. For larger data (strings, buffers), load it into free RAM above `0x7E00`:

```nasm
; After boot sector loads stage 2 into 0x7E00
mov bx, 0x7E00       ; buffer address
mov ax, [bx]         ; read word from that address
```

## Pointer Size

In real mode, a pointer is **2 bytes** (16-bit offset). A full segment:offset pointer is 4 bytes (2 bytes segment + 2 bytes offset).

---

🔗 [[boot/bios-loading-process]] — where 0x7C00 comes from
🔗 [[asm/registers]] — how segment registers (cs, ds, es, ss) work