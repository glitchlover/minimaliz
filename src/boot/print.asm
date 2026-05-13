print: 
  ; print 'OK'
  mov ah, 0x0e ; switching to teletype mode
  mov al, 'O'  ; everytime we want to print a char
  int 0x10     ; and finally iterrupt on every char

  mov ah, 0x0e
  mov al, 'K'
  int 0x10

  ; print new line
  mov ah, 0x0e
  mov al, 13
  int 0x10

  mov ah, 0x0e
  mov al, 10
  int 0x10

  ; print ABCD...Z
  mov ah, 0x0e
  mov al, 'A'
  int 0x10

  loop:
    inc al
    cmp al, 'Z' + 1
    je .done
    int 0x10
    jmp loop
  .done:
    
