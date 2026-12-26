object A {
  def f(
      a: Int,
      b: Int
  ): Int = {
    if (a) {
      b
    } else {
      c
    }
    x
      .map { y =>
        y
      }
      .foo()
    val z =
      1
//     ^ 6
    x match {
      case 1 =>
        2
//       ^ 8
      case _ => 3
    }
  }
}
