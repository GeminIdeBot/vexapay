; Код для переключения в защищенный режим
switch_to_pm:
    cli ; Выключаем прерывания
    lgdt [gdt_descriptor] ; Загружаем GDT
    mov eax, cr0
    or eax, 0x1 ; Устанавливаем бит защищенного режима в CR0
    mov cr0, eax
    jmp CODE_SEG:init_pm ; Делаем дальний переход для очистки конвейера

[bits 32]
init_pm:
    ; Устанавливаем сегментные регистры
    mov ax, DATA_SEG
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    ; Устанавливаем стек
    mov ebp, 0x90000
    mov esp, ebp

    ; Переходим к 32-битному коду в boot.asm
    call BEGIN_PM
