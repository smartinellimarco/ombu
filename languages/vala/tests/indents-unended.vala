void f () {
  var a = b
    .c ()
    .d ();

  b.c (1)
    .d ();

  return b
    .c ();
}
