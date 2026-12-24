int whole(void) {
#if A
  int a;
  if (a) {
    b();
  }
#else
  c();
#endif
}

int cut(void) {
#if A
  if (a) {
#else
  if (b) {
#endif
    c();
  }

#ifdef A
  for (;;) {
    d();
#else
  while (1) {
#endif
    e();
  }

  for (int i = 0; i < 2; i++)
#ifdef A
    f("#");
#else
    g();
#endif

  return a
#ifdef A
         && b
#endif
    ;
}

int h;
