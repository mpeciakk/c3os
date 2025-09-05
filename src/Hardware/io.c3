module hardware::io;

extern fn void outb(char ch, ushort port) @inline @export("outb");
