void foo(int x)
{
  while (x > 0) {
    x--;
    continue;
  }

  for (int i = 0; i < 5; ++i) {
    x++;
    break;
  }

  do {
    x++;
  } while (x < 0);

  for (a = first(x); a;
       a = next(a)) {
    x++;
  }

  for (a = first(x),
       b = a;
       a && b;
       a = next(a), b = a)
    x++;

  for (;
       x;
       x--)
    y++;
}

#define each(a, b) \
  for (a = first(b); a; \
       a = next(a))
