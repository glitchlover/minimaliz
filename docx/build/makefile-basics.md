---
tags: #build #make #automation
created: 2026-05-11
---

# Makefile Basics

**Make** runs commands from a file called `Makefile`. It tracks which files changed and only rebuilds what's needed.

## The Simplest Makefile

```make
build:
	nasm -f bin src/boot/boot.asm -o dist/boot.bin

run:
	qemu-system-x86_64 -drive file=dist/boot.bin,format=raw,if=ide -boot c -nographic
```

Run with:
```bash
make build   # assemble
make run     # boot
```

## Key Rules

1. **Tabs, not spaces** — the command under a target MUST start with a tab character (`\t`), not spaces. This is the most common Makefile error.
2. **Target name** — what comes before the `:` (e.g., `build:`, `run:`)
3. **Dependencies** — files after `:` that must exist or be built first
4. **`@` prefix** — suppress the command from being printed before it runs

## A Better Makefile

```make
ASM = nasm
ASMFLAGS = -f bin -Worphan-labels -O0

SRC = src/boot/boot.asm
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
	qemu-system-x86_64 -drive file=$(DIST),format=raw,if=ide -boot c -nographic

clean:
	rm -rf dist
```

## Variables

- `$(VAR)` — substitute the value of `VAR`
- `$<` — first dependency (the input file)
- `$@` — the target (the output file)

## The `.PHONY` Line

Targets like `clean` and `run` don't produce files. Without `.PHONY`, Make thinks `clean` is a file and tries to build it. Always declare phony targets:

```make
.PHONY: all build run clean
```

## Common Pattern: Pattern Rules

For building multiple `.asm` files:

```make
SRC = src/boot
DIST = dist

%.bin: $(SRC)/%.asm
	@mkdir -p $(DIST)
	$(ASM) $(ASMFLAGS) $< -o $@
```

This rule: "to build a `.bin` file, use the matching `.asm` file in `src/boot/`".

---

🔗 [[build/nasm-cli]] — what each nasm flag does
🔗 [[build/qemu-cli]] — what each qemu flag does