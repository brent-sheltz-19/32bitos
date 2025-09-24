
bits 16
org 0x01000

start:
    mov si, msg
.loop:
    lodsb
    or al, al
    jz .halt
    mov ah, 0x0E
    int 0x10
    jmp .loop
.halt:
    hlt
    jmp .halt

msg: db "It works!", 0

times 2048- ($ - start) db 0
