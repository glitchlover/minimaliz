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

---

🔗 [[nasm-cli]] — assemble with NASM
🔗 [[instructions]] — call your included routines
