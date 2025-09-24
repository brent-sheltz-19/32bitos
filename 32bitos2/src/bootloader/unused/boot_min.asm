bits 16
org 0x7C00

    mov byte [bootdrive], dl    ; save boot drive number passed by BIOS
    mov bx, greeting
    call print16
    call print16_nl
    mov ax, 0x0100       ; segment to load kernel
    mov es, ax
    mov bx, 0x0000       ; offset for kernel load
    mov ah, 0x02         ; BIOS read sectors
    mov al, 2           ; number of sectors
    mov ch, 0            ; cylinder 0
    mov cl, 2            ; sector 2 (kernel)
    mov dh, 0            ; head 0
    mov dl, [bootdrive]  ; boot drive from saved byte
    int 0x13
    jc disk_error_print  ; jump if carry set (error)
    mov bx, 0x0
    jmp   jumptomain  ; jump to loaded kernel
bootdrive: db 0
disk_error: db "Disk read error", 0
sectors_error: db "Incorrect number of sectors read", 0
greeting: db "hello world in bootloader", 0
; print16 - print zero-terminated string pointed by BX
print16:
    pusha
.print_loop:
    mov al, [bx]
    cmp al, 0
    je .done
    mov ah, 0x0E
    int 0x10
    inc bx
    jmp .print_loop
.done:
    popa
    ret

; print16_nl - print newline and carriage return
print16_nl:
    pusha
    mov ah, 0x0E
    mov al, 0x0A  ; newline
    int 0x10
    mov al, 0x0D  ; carriage return
    int 0x10
    popa
    ret

disk_error_print:
    mov bx, disk_error
    call print16
    call print16_nl
    jmp error_loop

error_loop:
    hlt             ; halt CPU - infinite loop
    jmp error_loop
 
times 500 - ($ - $$) db 0
jumptomain:

jmp   0x0100:0 
times 510 - ($ - $$) db 0

dw 0xAA55