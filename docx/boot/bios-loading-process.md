---
tags: #boot #bios #real-mode #beginner
created: 2026-05-11
---

# BIOS Loading Process

When you press the power button, a lot happens before your code runs. Here's the simplified version.

## Step-by-Step

### 1. Power On / Reset
The CPU starts at a known address (`0xFFFFFFF0` on modern PCs) — this is burned into hardware. That address contains a **jump** to the BIOS firmware.

### 2. POST — Power-On Self-Test
The BIOS runs hardware checks. Memory test, keyboard, display — making sure basic hardware works.

### 3. Find a Boot Device
The BIOS checks boot order (configured in BIOS setup). It tries each device in order:
1. Try to read the first sector (512 bytes)
2. Check bytes 510-511 = `0x55 0xAA`
3. If valid → boot it. If not → try next device.

### 4. Load Boot Sector to Memory
When a valid boot sector is found, the BIOS:
1. Reads 512 bytes from the device
2. Copies them to memory address `0x0000:0x7C00`
3. Sets `CS:IP = 0x0000:0x7C00`
4. Executes a far jump to that address

**Your code is now running.**

### 5. You're in Real Mode
Once your boot sector executes, you're in **16-bit real mode**:
- 16-bit registers (ax, bx, cx, dx, etc.)
- 1 MB max memory
- No memory protection (any code can write anywhere)
- BIOS interrupts available (INT 0x10 for video, INT 0x13 for disk, etc.)

## Memory Map at Boot

```
0x0000 - 0x03FF   Interrupt Vector Table (256 pointers)
0x0400 - 0x04FF   BIOS Data Area (keyboard buffer, disk params, etc.)
0x0500 - 0x7BFF   Free RAM
0x7C00 - 0x7DFF   YOUR BOOT SECTOR (loaded here by BIOS)
0x7E00 - 0x9FFFF   Free RAM
0xA0000 - 0xBFFFF  Video RAM (VRAM)
0xC0000 - 0xFFFFF  BIOS ROM and hardware
```

## Key Takeaway

**Your boot sector lives at 0x7C00.** This is where your code starts. The BIOS gives you 512 bytes, 16-bit mode, and nothing else. Everything else you build.

---

🔗 [[boot-sector-anatomy]] — what's in those 512 bytes
🔗 [[asm/registers]] — the 16-bit registers you have access to