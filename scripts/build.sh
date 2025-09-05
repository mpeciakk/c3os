c3c build -g
yasm -felf32 src/boot.asm -o build/boot.o

i686-elf-gcc -m32 -T src/linker.ld -o build/c3os.bin -O0 -nostdlib $(find build -name "*.o")