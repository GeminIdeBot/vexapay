; Функция для чтения с диска
disk_load:
    push dx
    mov ah, 0x02 ; Функция чтения секторов
    mov al, dh   ; Количество секторов для чтения
    mov ch, 0x00 ; Цилиндр
    mov dh, 0x00 ; Головка
    ; CL уже должен содержать номер сектора
    ; DL уже должен содержать номер диска
    ; ES:BX должен быть указателем на буфер
    int 0x13
    jc .disk_error
    pop dx
    cmp al, dh
    jne .disk_error
    ret
.disk_error:
    mov bx, MSG_LOAD_FAIL
    call print_string
    jmp $
