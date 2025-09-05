module lib::log;
import hardware;

fn void kprint(char ch) { io::outb(ch, 0x3F8); }

fn void kprintln(String format, args...) {
  int length = format.len;

  for (int i = 0, int arg_index = 0; i < length; i++) {
    char ch = format[i];

    if (ch != '%') {
      kprint(ch);
      continue;
    } else {
      i++;

      if (format[i] == 's') {
        any arg = args[arg_index];
        arg_index++;

      } else if (format[i] == 'c') {
        any arg = args[arg_index];
        arg_index++;

      } else if (format[i] == 'd') {
        any arg = args[arg_index];
        arg_index++;
      }
    }
  }
}