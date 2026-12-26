class A(
    a: B,
    c: D
) extends E {
  val f = g +
    h
  val i =
    "j" +
      "k"
//       ^ 4
  test(
    a =
      b,
    c ->
//      ^ 4 eof
      d,
    "e" +
//       ^ 4 eof
      "f"
  )
  g { v =>
    a &&
    b
  }
  if (
    a ||
    b
  ) {
    c
  }
}
