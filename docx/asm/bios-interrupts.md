---
tags: #asm #interrupts #bios #beginner
created: 2026-05-11
---

# BIOS Interrupts

An **interrupt** is like a phone call to the BIOS. You set up registers with what you want, trigger the interrupt, and the BIOS does the work.

## The Pattern

Every BIOS interrupt follows this pattern:

```
1. Set up register values (tells BIOS what you want)
2. Execute INT instruction (makes the call)
3. Read result from registers (BIOS writes answer back)
```

## The Golden Rule

> `ah` = **function number** (which specific thing you want)
> Other registers = **arguments** (details of what you want)

Before calling `INT`, you almost always set `ah` to a function code.

## Important Interrupts

### INT 0x10 — Video Services (Printing to Screen)

```nasm
mov ah, 0x0E        ; function: teletype output
mov al, 'H'          ; character to print
int 0x10             ; call BIOS video interrupt
```

### INT 0x13 — Disk Services (Reading from Disk)

```nasm
mov ah, 0x02         ; function: read sectors
mov al, 1            ; how many sectors to read
mov ch, 0            ; cylinder (track) number
mov cl, 2            ; sector number (2 = second sector)
mov dh, 0            ; head number
mov dl, 0x80         ; drive number (0x80 = first HDD, 0x00 = floppy)
mov bx, 0x7E00       ; where to load the data (memory buffer)
int 0x13             ; call BIOS disk interrupt
; result: CF = 0 on success, CF = 1 on error
```

### INT 0x16 — Keyboard Services (Reading Keys)

```nasm
mov ah, 0x00         ; function: wait for keypress
int 0x16             ; call BIOS keyboard interrupt
; result: AH = scan code, AL = ASCII character
```

## Common Interrupt Reference

| Interrupt | What it does | Key function in `ah` |
|-----------|--------------|----------------------|
| `0x10` | Video (display) | `0x0E` = print char, `0x03` = get cursor |
| `0x13` | Disk I/O | `0x02` = read, `0x03` = write |
| `0x16` | Keyboard | `0x00` = read key, `0x01` = check key |
| `0x19` | Reboot | — (no ah needed) |

## A Real Example — Print 'A'

```nasm
mov ah, 0x0E         ; set function: teletype output
mov al, 'A'           ; character to print
int 0x10             ; call BIOS
jmp $               ; loop forever
times 510-($-$$) db 0
db 0x55, 0xAA
```

This prints 'A' to the screen. Every character you see when you boot up comes from this interrupt.

---

🔗 [[print-character]] — detailed INT 0x10 teletype mode
🔗 [[instructions]] — the MOV and INT instructions