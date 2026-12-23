class A extends B {
  A() {
    exists(int i |
      i = 1
    )
  }
}

predicate c(
  int d
) {
  d = 1
}
