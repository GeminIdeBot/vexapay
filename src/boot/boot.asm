; Загрузчик, который переключается в защищенный режим
; и передает управление ядру.

[org 0x7c00]
[bits 16]

KERNEL_OFFSET equ 0x1000 ; Адрес, куда мы временно загрузим ядро

    mov [BOOT_DRIVE], dl ; BIOS сохраняет номер загрузочного диска в DL

    mov bp, 0x9000
    mov sp, bp

    mov bx, MSG_REAL_MODE
    call print_string

    call load_kernel

    mov bx, MSG_PROT_MODE
    call print_string

    call switch_to_pm

    jmp $ ; Здесь мы уже не должны оказаться

%include "src/boot/print_string.asm"
%include "src/boot/disk_load.asm"
%include "src/boot/gdt.asm"
%include "src/boot/switch_pm.asm"

[bits 16]
BOOT_DRIVE: db 0
MSG_REAL_MODE: db "Started in 16-bit Real Mode", 0
MSG_PROT_MODE: db "Switching to 32-bit Protected Mode", 0
MSG_LOAD_SUCCESS: db "Kernel loaded successfully", 0
MSG_LOAD_FAIL: db "Kernel load failed", 0

load_kernel:
    mov bx, MSG_LOAD_SUCCESS
    call print_string
    ; Читаем 1 сектор (ядро) со 2-го сектора диска
    mov dh, 1 ; пока что читаем только 1 сектор
    mov cl, 2 ; номер сектора для чтения
    mov bx, KERNEL_OFFSET ; адрес, куда читать
    call disk_load
    ret

[bits 32]
; Начало выполнения в 32-битном режиме
BEGIN_PM:
    mov ebx, MSG_PM_WELCOME
    call print_string_pm

    call KERNEL_OFFSET ; Вызываем наше ядро!

    jmp $ ; Бесконечный цикл

MSG_PM_WELCOME: db 'Landed in 32-bit Protected Mode', 0

print_string_pm:
    pusha
    mov edx, 0xb8000 ; Адрес видеопамяти
.loop:
    mov al, [ebx] ; Символ
    mov ah, 0x0f ; Атрибут (белый на черном)
    cmp al, 0
    je .done
    mov [edx], ax
    add ebx, 1
    add edx, 2
    jmp .loop
.done:
    popa
    ret

times 510 - ($ - $) db 0
dw 0xaa55
