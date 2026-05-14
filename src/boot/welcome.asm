; printing welcome to minimaliz os

mov si, _welcome

.print_msg:
  lodsb
  or al, al
  je .done
  mov ah, 0x0e
  int 0x10
  jmp .print_msg

.done:
  jmp$
  
_welcome: db "Wellcome to Minimaliz OS!", 0
