---
tags: #build #qemu #emulator
created: 2026-05-11
---

# QEMU CLI

**QEMU** is an emulator that runs your boot sector like real hardware. It pretends to be a PC — BIOS, CPU, memory, disk, everything.

## Basic Command

```bash
qemu-system-x86_64 dist/boot.bin -nographic
```

Breakdown:
- `dist/boot.bin` — use this file as a hard drive (QEMU auto-detects raw binary)
- `-nographic` — no GUI window, text only (use in terminal)

## The Key Flags

### Drive Interface Types

| Interface | Flag | Use case |
|-----------|------|----------|
| `if=ide` | Hard disk | BIOS can boot from it directly |
| `if=floppy` | Floppy drive | Boot sector at byte 0 of a 1.44MB image |
| `if=cdrom` | DVD/CD | Requires ISO format, uses El Torito boot |

For boot sector development, **`if=ide` with `-boot c`** is the simplest path when using explicit `-drive` flags. QEMU auto-detects raw binary files when passed directly as an argument.

### Drive Interface Types

| Interface | Flag | Use case |
|-----------|------|----------|
| `if=ide` | Hard disk | BIOS can boot from it directly |
| `if=floppy` | Floppy drive | Boot sector at byte 0 of a 1.44MB image |
| `if=cdrom` | DVD/CD | Requires ISO format, uses El Torito boot |

### Boot Order

| Flag | What it means |
|------|---------------|
| `-boot c` | Boot from hard disk first |
| `-boot d` | Boot from CD/DVD first |
| `-boot n` | Boot from network (PXE) first |
| `-boot order=dc` | Try DVD, then hard disk |

### Display Modes

| Flag | Effect |
|------|--------|
| `-nographic` | No GUI, text only in terminal (Ctrl+A X to exit) |
| (none) | Open a GUI window |
| `-serial stdio` | Send serial port to terminal |

## Exiting QEMU

When using `-nographic`:
- Press **Ctrl+A** then **X** to exit

When using the GUI window:
- Click the X button on the window

## Checking Boot Output

If the boot sector prints characters via BIOS interrupts, they appear in the QEMU window/terminal.

If the boot sector does `jmp $` (infinite loop), you'll see a blank screen or cursor. If you see nothing at all, the boot sector didn't run (check the boot signature `0x55 0xAA`).

## Common Issues

| Problem | Cause | Fix |
|---------|-------|-----|
| `Boot failed: could not read the boot disk` | No valid boot sector in the file | Check bytes 510-511 = `0x55 0xAA` |
| Shows wrong output | QEMU not detecting as bootable | Use `-drive file=dist/boot.bin,format=raw,if=ide -boot c` explicitly |
| Shows DVD/CD error first | Boot order starts with DVD | Add `-boot c` to prioritize hard disk |

## Full Minimal Command

```bash
qemu-system-x86_64 dist/boot.bin -nographic
```

That's it. Everything else is optional.

---

🔗 [[nasm-cli]] — assemble the binary before booting
🔗 [[makefile-basics]] — automate with `make run`