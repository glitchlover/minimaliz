; creating new line
mov ah, 0x0e
mov al, 13
int 0x10

mov ah, 0x0e
mov al, 10
int 0x10

; trying to print a line
mov si, label

str_loop:
    lodsb
    or al, al
    jz str_done
    mov ah, 0x0e
    int 0x10
    jmp str_loop

str_done:
jmp $

label:
    db "So, as you see, the boot loader is booting", 0
