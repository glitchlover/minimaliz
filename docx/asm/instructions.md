---
tags: #asm #instructions #beginner
created: 2026-05-11
---

# Core Instructions

These are the building blocks of every program.

## Moving Data — `mov`

```nasm
mov dest, src        ; dest = src
```

```nasm
mov ax, 42           ; number → register
mov bx, ax           ; register → register
mov [0x7C00], ax     ; register → memory address
mov ax, [0x7C00]     ; memory address → register
mov byte [label], 0  ; byte → memory
```

## Arithmetic — `add`, `sub`, `inc`, `dec`

```nasm
add ax, bx          ; ax = ax + bx
sub ax, 1           ; ax = ax - 1
inc ax              ; ax = ax + 1
dec ax              ; ax = ax - 1
```

## Comparison — `cmp`

```nasm
cmp ax, bx          ; compute (ax - bx) and set FLAGS only
                    ; doesn't store the result
```

After `cmp`, you use a **conditional jump** (next note) to act on the result.

## Jump — `jmp`

```nasm
jmp label           ; go to 'label' and keep running from there
jmp short label     ; short jump (1 byte offset, faster)
jmp near label      ; near jump (2 byte offset, more range)
```

## Subroutines — `call`, `ret`

```nasm
call my_function    ; go to 'my_function', remembering where you came from
; ... code continues here when 'ret' executes ...

my_function:
    ; do something
    ret             ; return to the instruction after 'call'
```

`call` pushes the return address on the stack. `ret` pops it and jumps back.

## Stack — `push`, `pop`

```nasm
push ax             ; sp -= 2; [sp] = ax
pop bx              ; bx = [sp]; sp += 2
push word 0         ; push a 16-bit value
```

## Flag Manipulation — `test`

```nasm
test ax, ax        ; compute (ax AND ax), set FLAGS
                   ; useful for checking if ax == 0 (ZF=1 if zero)
```

## Quick Reference

| Instruction | What it does |
|-------------|---------------|
| `mov a, b` | Copy b into a |
| `add a, b` | a = a + b |
| `sub a, b` | a = a - b |
| `inc a` | a = a + 1 |
| `dec a` | a = a - 1 |
| `cmp a, b` | Set flags based on (a - b) |
| `jmp label` | Go to label |
| `call label` | Call subroutine |
| `ret` | Return from subroutine |
| `push a` | Push a onto stack |
| `pop a` | Pop from stack into a |
| `test a, b` | Set flags based on (a AND b) |

---

🔗 [[conditions]] — using cmp + jmp together
🔗 [[bios-interrupts]] — calling BIOS with specific register values