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
  lodsb                  ; loaded the characters SI register pointed to
  or al, al              ; comparing al = 0, if 0 then jump to str_done
  jz str_done            ; ↩
  mov ah, 0x0e
  int 0x10
  jmp str_loop

str_done:
  jmp $

label:
  db "So, as you see, the boot loader is booting", 0
  ; 0 signifies the end of the string
