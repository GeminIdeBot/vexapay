; GDT (Global Descriptor Table)
gdt_start:
    ; Нулевой дескриптор
    dd 0x0
    dd 0x0

; Дескриптор сегмента кода (CS)
gdt_code:
    dw 0xffff    ; Лимит (первые 16 бит)
    dw 0x0       ; База (первые 16 бит)
    db 0x0       ; База (16-23 биты)
    db 0x9a      ; Флаги доступа
    db 11001111b ; Флаги + старшие 4 бита лимита
    db 0x0       ; База (24-31 биты)

; Дескриптор сегмента данных (DS, SS, ES, FS, GS)
gdt_data:
    dw 0xffff
    dw 0x0
    db 0x0
    db 0x92
    db 11001111b
    db 0x0

gdt_end:

; Дескриптор GDT
gdt_descriptor:
    dw gdt_end - gdt_start - 1 ; Размер GDT
    dd gdt_start             ; Адрес GDT

CODE_SEG equ gdt_code - gdt_start
DATA_SEG equ gdt_data - gdt_start
