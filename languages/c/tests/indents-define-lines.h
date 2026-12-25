#define A(b, c)                                                                \
  d(b, &(c));                                                                  \
  static int e = b;                                                            \
  f(c);                                                                        \
  g

#define H(i)                                                                   \
  do {                                                                         \
    j(i);                                                                      \
    k(i);                                                                      \
  } while (0)
