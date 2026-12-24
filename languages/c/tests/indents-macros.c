FOO(1) static int a(void) {
  list_for_each(a, b) {
    c();
  }

  TAILQ_FOREACH(a, &b, c)
                         ^ 2 eof
    d();

  LOCK()
  e();
  UNLOCK();

  return 0;
}

TEST("a", b) {
  a();
}

struct FOO a {
  LIST_ENTRY(a) b;
  int c;
} FOO(1);
