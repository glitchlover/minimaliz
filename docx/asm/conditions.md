---
tags: #asm #conditions #flags #beginner
created: 2026-05-11
---

# Making Decisions — Conditions and Jumps

Assembly has no `if` statements. Instead, you compare values (which sets CPU **flags**) and then jump based on those flags.

## The FLAGS Register

After arithmetic operations, the CPU updates internal flags. The key ones:

| Flag | Name | Set when result is... |
|------|------|----------------------|
| `ZF` | Zero Flag | Exactly 0 |
| `SF` | Sign Flag | Negative |
| `CF` | Carry Flag | Unsigned overflow |
| `OF` | Overflow Flag | Signed overflow |

## Step 1 — `cmp` (Compare)

```nasm
cmp ax, bx        ; computes (ax - bx), sets FLAGS only
                  ; ax and bx are unchanged
```

## Step 2 — `jmp` (Conditional Jump)

```nasm
je  label         ; jump if equal (ZF = 1)
jne label         ; jump if not equal (ZF = 0)
jl  label         ; jump if less (signed) (SF != OF)
jle label         ; jump if less or equal
jg  label         ; jump if greater (signed)
jge label         ; jump if greater or equal

ja  label         ; jump if above (unsigned) (CF = 0 && ZF = 0)
jb  label         ; jump if below (unsigned) (CF = 1)
```

## Example — If-Else

```nasm
cmp ax, bx
jge .else_branch   ; if (ax < bx) skip to .else_branch

; then block (ax >= bx)
mov cx, 1
jmp .end

.else_branch:
mov cx, 2

.end:
; cx = 1 if ax >= bx, else 2
```

## Example — Loop Until Zero

```nasm
mov cx, 5          ; counter = 5

.loop:
; do something
dec cx             ; counter--
cmp cx, 0
jne .loop          ; if counter != 0, repeat

; loop ends here when cx == 0
```

## Checking if a Register is Zero

```nasm
test ax, ax        ; set flags based on (ax & ax)
jne .not_zero      ; if ZF = 0 (ax != 0), jump
; ax is zero here
```

## Combining: If-Else Max Function

```nasm
max:
    cmp ax, bx
    jge .ax_is_max
    ; bx is greater
    mov ax, bx
    jmp .done
.ax_is_max:
    ; ax is already the max, do nothing
.n_done:
    ret
```

---

🔗 [[instructions]] — the CMP and JMP instructions
🔗 [[bios-interrupts]] — reading keyboard with conditional loops