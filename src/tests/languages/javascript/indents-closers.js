foo(function () {
  a();
}, function () {
  b();
});

if (a) {
  b();
} else if (c) {
  d();
} else {
  e();
}
