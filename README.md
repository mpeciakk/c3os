# C3OS - A C3 Language Operating System Kernel

A proof-of-concept operating system kernel written in the C3 programming language, targeting x86-32 architecture with multiboot2 support.

## Overview

C3OS is an experimental operating system kernel that demonstrates the capabilities of the C3 programming language in systems programming. The kernel implements a higher-half memory model and provides a foundation for further OS development.

## Features

- **C3 Language**: Written primarily in C3 with x86 assembly boot code
- **Multiboot2 Compatible**: Boots with Limine bootloader
- **Higher-Half Kernel**: Runs at virtual address `0xC0000000`
- **Serial Debugging**: Built-in serial port logging system
- **Cross-Compilation**: Builds for x86-32 ELF target
- **Bare-Metal**: No standard library dependencies

## Project Structure

```
src/
├── main.c3              # Kernel entry point (kmain function)
├── boot.asm             # x86 assembly bootloader and memory setup
├── linker.ld            # Linker script for memory layout
└── ...                  # Other source files

scripts/
├── build.sh             # Main build script
├── init.sh              # Build environment setup
├── make_iso.sh          # ISO image creation
└── run.sh               # QEMU execution script

build/
├── c3os.bin             # Final kernel binary
├── image.iso            # Bootable ISO image
└── obj/                 # Object files
```

## Prerequisites

- C3 compiler (`c3c`)
- i686-elf-gcc cross-compiler
- YASM assembler
- Limine bootloader
- QEMU (for testing)

## Building

1. **Setup Development Environment**:
   ```bash
   ./scripts/init.sh
   ```

2. **Build the Kernel**:
   ```bash
   ./scripts/build.sh
   ```

3. **Create Bootable ISO**:
   ```bash
   ./scripts/make_iso.sh
   ```

## Running

### Using QEMU
```bash
./scripts/run.sh
```

## References

- [C3 Language Documentation](https://c3-lang.org/)
- [Multiboot2 Specification](https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html)
- [Limine Bootloader](https://limine-bootloader.org/)
- [OSDev Wiki](https://wiki.osdev.org/)
