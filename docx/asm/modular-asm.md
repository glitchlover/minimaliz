---
tags: #asm #nasm #modular #include #beginner
created: 2026-05-12
---

# Modular Assembly — Separating Files in NASM

NASM lets you split code across multiple `.asm` files and combine them with `%include`.

## Why Split Files?

- **Reusability** — write a print routine once, use it everywhere
- **Readability** — keep boot sector small, move helpers to separate files
- **Organization** — group related code (disk I/O, printing, etc.)

## The Pattern

### 1. Create a helper file

`src/boot/print.asm`:
```nasm
print:
  mov ah, 0x0e
  mov al, 'O'
  int 0x10

  mov ah, 0x0e
  mov al, 'K'
  int 0x10
  ; ... rest of print code
```

### 2. Include it in your main file

`src/boot/boot.asm`:
```nasm
%include "print.asm"

exit:
  jmp $

times 510-($-$$) db 0
db 0x55, 0xAA
```

### 3. Assemble normally

```bash
nasm -f bin src/boot/boot.asm -o dist/boot.bin
```

No special flags needed. NASM just textually inserts the included file before assembling.

## How `%include` Works

It's a simple text substitution. At assembly time, NASM replaces:
```nasm
%include "print.asm"
```
...with the entire contents of `print.asm`.

## File Paths

You can use relative paths:

```nasm
%include "print.asm"           ; same directory
%include "utils/screen.asm"     ; subdirectory
%include "../shared/mem.asm"    ; parent directory
```

## Rules

- Files should not have `times`/`db` padding or boot signature — only the main file should have those
- Labels defined in included files are visible to all included files
- No recursion — a file cannot include itself

## When to Split

| Size | Keep it in one file |
|------|---------------------|
| < 50 lines | One file is fine |
| > 50 lines | Split helpers out |
| Reusable across projects | Make a library file |

## Defining Strings

You can define strings as byte arrays:

```nasm
message: db "Hello World", 0
```

The `0` at the end is a **null terminator** — it marks where the string ends.

## Printing a String

Use `lodsb` to load bytes one at a time, and `or al, al` to check for null:

```nasm
; src/boot/print.asm

; Print a null-terminated string
print_string:
  lodsb                 ; load byte from [si] into al, si++
  or al, al             ; set flags based on al (zero if al=0)
  jz str_done           ; if al == 0, string is done
  mov ah, 0x0e
  int 0x10              ; print the character
  jmp print_string      ; continue to next character

str_done:
  ret
```

Then in your main file:

```nasm
%include "print.asm"

message: db "Hello World", 0

start:
  mov si, message
  call print_string

  jmp $
  times 510-($-$$) db 0
  db 0x55, 0xAA
```

## Key Instructions

| Instruction   | What it does                                           |
| ------------- | ------------------------------------------------------ |
| `lodsb`       | `al = [si]`, then `si = si + 1`                        |
| `or al, al`   | sets ZF=1 if al is zero (like `cmp al, 0` but shorter) |
| `jz str_done` | jump if zero flag is set (string ended)                |

## Why `or al, al` instead of `cmp al, 0`?

Both work, but `or al, al` is shorter (1 byte vs 3 bytes) and sets the same flags. It's a common x86 idiom for "check if zero".

## New Line

To print a new line, output ASCII 13 (carriage return) then 10 (line feed):

```nasm
mov ah, 0x0e
mov al, 13
int 0x10

mov ah, 0x0e
mov al, 10
int 0x10
```

---

🔗 [[print-character]] — INT 0x10 teletype mode
🔗 [[instructions]] — MOV, CALL, RET, LODSB

