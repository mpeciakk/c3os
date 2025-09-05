import lib;

fn void kmain(int magic, int addr) @noreturn @export("kmain") {
  log::kprintln("Hello, World!");
}