; boot sector
; 512 bytes long
jmp $
times 510-($-$$) db 0
db 0x55, 0xAA