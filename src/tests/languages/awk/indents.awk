{
  if (a) {
    print b
  } else {
    f(c,
      d)
  }
}

function g(h) {
  switch (h) {
  case 1:
    print 1
    break
#                                       ^ 2
  default:
    exit 1
  }
}
