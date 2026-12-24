program a
int c;
ss d {
  state e {
    when (c == 2) {
      %%if (f) {
        ^^ @c
        c = 1;
      %%} else {
          ^^^^ @c
        c = 2;
      %%}
    } state e
  }
}
