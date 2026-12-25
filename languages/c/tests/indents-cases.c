void g() {
  switch (a) {
  case 1:
    b();
    c();
    break;
  case 2:
    d();
    return;
  default:
    e();
    f();
        ^ 4
  }
}

void h() {
  switch (a) {
  case 1:
    // b
  case 2:
    c();
    // d

  // e
  default:
    f();
    // g
  }
}
