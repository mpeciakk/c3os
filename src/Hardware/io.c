void outb(unsigned char ch, unsigned short port) {
  asm volatile("outb %0, %1" : : "a"(ch), "Nd"(port));
}