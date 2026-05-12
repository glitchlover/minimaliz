[org 0x7c00]

%include "print.asm"
%include "print_string.asm"

start:
jmp exit

times 510-($-$$) db 0
db 0x55, 0xAA

exit:
jmp $