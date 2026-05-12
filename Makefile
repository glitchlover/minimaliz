ASM  = nasm
ASMFLAGS = -f bin -Worphan-labels -O0 -I "src/boot/"

SRC  = src/boot/boot.asm
DIST = dist/boot.bin

.PHONY: all build run clean

all: clean build run

build: $(DIST)

$(DIST): $(SRC)
	@mkdir -p dist
	@echo "  ASM     $<"
	$(ASM) $(ASMFLAGS) $< -o $@

run:
	@echo "  QEMU    $(DIST)"
	qemu-system-x86_64 $(DIST) -nographic

clean:
	rm -rf dist
