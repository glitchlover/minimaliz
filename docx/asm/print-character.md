---
tags: #asm #print #output #beginner
created: 2026-05-11
---

# Print a Character — INT 0x10 Teletype

The easiest way to output text is the **teletype mode** of BIOS interrupt `0x10`. It prints one character and moves the cursor forward — like a typewriter.

## The Code

```nasm
; Print character 'H'
mov ah, 0x0E         ; BIOS function: teletype output
mov al, 'H'           ; Character to print (ASCII code)
int 0x10             ; Call BIOS video interrupt
```

After `int 0x10`, the character 'H' appears on screen.

## Full Boot Sector That Prints 'H'

```nasm
; src/boot/boot.asm
; Print 'H' then loop forever

mov ah, 0x0E         ; Set teletype mode (AH = 0x0E)
mov al, 'H'          ; Character to print
int 0x10            ; Call BIOS — 'H' appears on screen

jmp $               ; Infinite loop
times 510-($-$$) db 0
db 0x55, 0xAA
```

## How It Works

1. `ah = 0x0E` tells BIOS "use teletype mode"
2. `al = 'H'` gives the ASCII code of 'H' (which is 72, or `0x48`)
3. `int 0x10` triggers the video interrupt

The BIOS takes over, puts 'H' on the screen at the current cursor position, then returns control to your code (which then hits `jmp $`).

## Printing Multiple Characters

To print multiple characters, call INT 0x10 multiple times:

```nasm
mov ah, 0x0E         ; set function
mov al, 'H'
int 0x10
mov al, 'i'
int 0x10
mov al, '!'
int 0x10
; screen shows: Hi!
```

## What Teletype Does

- Prints the character in `al` at current cursor position
- Advances the cursor
- If cursor reaches end of line, wraps to next line
- If cursor reaches bottom, scrolls the screen up
- Optionally beeps for ASCII code 0x07 (bell)

## How to Build and Run

```bash
nasm -f bin src/boot/boot.asm -o dist/boot.bin
qemu-system-x86_64 -drive file=dist/boot.bin,format=raw,if=ide -boot c -nographic
```

Or simply:
```bash
make build && make run
```

## What's Next

Once you can print characters, you can print strings (by looping through each character). That's the foundation of every command-line interface.

---

🔗 [[bios-interrupts]] — the INT 0x10 interrupt in detail
🔗 [[boot/smallest-boot]] — the boot sector template
🔗 [[conditions]] — wait for a keypress with INT 0x16