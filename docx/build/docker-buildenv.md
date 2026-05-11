---
tags: #build #docker #environment
created: 2026-05-11
---

# Docker Build Environment

**Docker** packages all your build tools into a container — no installation, no conflicts, just run and build.

## The Problem

On Windows, you might not have NASM or QEMU installed. On Linux, versions might differ. Docker solves this by giving everyone the same environment.

## How It Works

```
You (Windows) → Docker Container → Linux + NASM + QEMU
```

The container is an isolated Linux with all tools pre-installed.

## The Dockerfile

In `buildenv/Dockerfile`:

```dockerfile
FROM randomdude/gcc-cross-x86_64-elf

RUN apt-get update && apt-get upgrade -y

# Assembler
RUN apt-get install -y nasm

# Bootloader tools (later, when you build an ISO)
RUN apt-get install -y xorriso grub-pc-bin grub-common

# Emulator
RUN apt-get install -y qemu-system

VOLUME /root/env
WORKDIR /root/env

CMD ["/bin/bash"]
```

## Build and Run

```bash
# Build the image
docker build -t os-buildenv buildenv/

# Run the container (mounts your project folder)
docker run --rm -it -v "${PWD}:/root/env" os-buildenv
```

- `--rm` — remove container when it exits
- `-it` — interactive terminal
- `-v "${PWD}:/root/env"` — mount current folder to `/root/env` inside the container
- `os-buildenv` — the image name

## Inside the Container

You're in a Linux shell at `/root/env` (which is your project folder). Run Make commands normally:

```bash
make build && make run
```

## Why PowerShell Docker is Tricky

In Docker on Windows PowerShell, QEMU's GUI (`-nographic` works but might not show output) and `-cdrom` path handling can behave differently. Use:
- `-nographic` for text-only output
- `-drive file=dist/boot.bin,format=raw,if=ide -boot c` if auto-detection fails
- Direct path for simple hard disk boot: `qemu-system-x86_64 dist/boot.bin -nographic`

---

🔗 [[build/makefile-basics]] — run `make` inside the container
🔗 [[boot/smallest-boot]] — the code being built