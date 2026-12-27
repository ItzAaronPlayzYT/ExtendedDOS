[BITS 16]
[ORG 0x7C00]
start:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    mov ax, 0x0003
    int 0x10
    mov si, PROMPT
    call PRINT

INPT_HNDLR:
    xor ah, ah
    int 0x16
    cmp al,0x0D
    je ENTER
    cmp al, 0x08
    je BACKSPACE
    mov ah, 0x0E
    int 0x10
    jmp INPT_HNDLR

BACKSPACE:
    mov ah, 0x0E
    mov al, 0x08
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 0x08
    int 0x10
    jmp INPT_HNDLR

ENTER:
    mov si, NEWLN
    call PRINT
    mov si, ERR_UNKWN_CMD
    call PRINT
    mov si, PROMPT
    call PRINT
    jmp INPT_HNDLR

PRINT:
    mov ah, 0x0E

.NXT_CHR
    lodsb
    test al, al
    jz .DONE
    int 0x10
    jmp .NXT_CHR
.DONE:
    ret

prompt db 'C:\>', 0
NEWLN db 13, 10, 0
ERR_UNKWN_CMD db 'Bad Command or File Name', 13, 10, 0
times 510-($-$$) db 0
dw 0xAA55
