module lib::std;

macro int @main_to_void_main(#m, int, char **) {
  #m();
  return 0;
}