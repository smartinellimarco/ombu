void a () {
  if (a &&
    b)
    c ();
  else if (d)
    e ();
  else
    f ();

  for (;;)
    a ();

  foreach (var a in b)
    c ();

  while (a)
    b ();

  switch (
    a
  ) {
    case b:
      c ();
      break;
  }
}
