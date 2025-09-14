/*
 * linker.ld - Скрипт для линковщика
 */
ENTRY(kmain)
OUTPUT_FORMAT(binary)

SECTIONS
{
    . = 0x100000; /* Адрес, с которого начнется ядро */

    .text : { *(.text) }
    .data : { *(.data) }
    .bss  : { *(.bss)  }
}
