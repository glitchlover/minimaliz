# Discribe all libraries to build our environment
# tag: os-buildenv
# run `docker run --rm -it -v "${PWD}:/root/env" os-buildenv`

# Installing all GCC compilation tools
FROM randomdude/gcc-cross-x86_64-elf

RUN apt-get update 
RUN apt-get upgrade -y

# To compile .bin file from .asm
RUN apt-get install -y nasm

# installing bootloader GRUB
RUN apt-get install -y xorriso
RUN apt-get install -y grub-pc-bin
RUN apt-get install -y grub-common

# Virtual machine
RUN apt-get install -y qemu-system

VOLUME /root/env
WORKDIR /root/env

CMD ["/bin/bash"]