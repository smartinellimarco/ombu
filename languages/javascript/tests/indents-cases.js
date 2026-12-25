function g() {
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
  }
}

function h() {
  switch (a) {
    case 1:
      // b
    case 2:
      c();
      // d
    default:
      f();
      // g
  }
}

b(`c
d`, {
  e,
  f: [
    g,
  ],
});
