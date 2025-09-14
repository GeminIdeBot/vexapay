# Инструменты
NASM = nasm
# Используем gcc -m32, так как установлен gcc-multilib.
CC = gcc -m32
LD = ld

# Исходные файлы
BOOT_SRC = src/boot/boot.asm
KERNEL_SRC = src/kernel/kmain.c

# Директория сборки
BUILD_DIR = build

# Цели сборки
BOOT_BIN = $(BUILD_DIR)/boot.bin
KERNEL_OBJ = $(BUILD_DIR)/kmain.o
KERNEL_BIN = $(BUILD_DIR)/kernel.bin
OS_IMAGE = $(BUILD_DIR)/os-image.bin

# Цель по умолчанию: собрать все
all: $(OS_IMAGE)

# Правило для сборки загрузчика
$(BOOT_BIN): $(BOOT_SRC)
	@mkdir -p $(@D)
	$(NASM) -f bin $< -o $@

# Правило для компиляции ядра в объектный файл
$(KERNEL_OBJ): $(KERNEL_SRC)
	@mkdir -p $(@D)
	$(CC) -fno-pie -ffreestanding -c $< -o $@

# Правило для линковки ядра
$(KERNEL_BIN): $(KERNEL_OBJ)
	$(LD) -m elf_i386 -o $@ -T src/kernel/linker.ld --oformat=binary $^

# Правило для создания финального образа ОС
$(OS_IMAGE): $(BOOT_BIN) $(KERNEL_BIN)
	cat $^ > $@

# Правило для запуска в QEMU
run: $(OS_IMAGE)
	qemu-system-i386 -fda $(OS_IMAGE)

# Правило для очистки
clean:
	rm -rf $(BUILD_DIR)

# Фиктивные цели
.PHONY: all run clean
