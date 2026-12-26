object A {
  def a(b: Int): Int = {
    if (b > 1)
      c()
//       ^ 6
    else if (b < 1)
      d()
//       ^ 6
    else
      e()
//       ^ 6
    while (b > 1)
      c()
//       ^ 6
    for (d <- b)
      c()
//       ^ 6
    b
  }
}
