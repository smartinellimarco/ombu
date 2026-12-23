machine A {
  var b: int;

  start state C {
    entry (d: int) {
      if (d > 1) {
        e(d);
      } else {
        f = 1;
      }
    }
  }
}
