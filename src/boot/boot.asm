[org 0x7c00]                          ; starts from 0x7c00
[bits 16]                             ; this stage only executes 16bit code

%include "print.asm"
%include "print_string.asm"

start:
  jmp exit

  times 510-($-$$) db 0                 ; load all the empty file to 0
  db 0x55, 0xAA                         ; boot signature for 511 and 512 byte
  ; alternatively you can say
  ; `dw 0xAA55`

exit:
  jmp $
