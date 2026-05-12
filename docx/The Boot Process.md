# Steps to A Booted System
- The BIOS is executed (From the ROM)
- BIOS reads the first 512 bytes of all [[Bootable Devices]].
- The BIOS loads the [[Bootloader]] into *address `0x7c00`*
- The [[Bootloader]] loads the [[Kernel]]
