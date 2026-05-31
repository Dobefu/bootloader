SRC_DIR := src
BUILD_DIR := build

.PHONY: clean test

all: $(BUILD_DIR)/boot.bin

clean:
	rm -rf build

test: all
	qemu-system-i386 -drive format=raw,file=$(BUILD_DIR)/boot.bin

$(BUILD_DIR)/boot.bin: $(SRC_DIR)/boot.asm
	mkdir -p $(@D)
	nasm $(SRC_DIR)/boot.asm -f bin -o $(BUILD_DIR)/boot.bin
