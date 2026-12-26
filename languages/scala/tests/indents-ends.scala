object Ends:
  object B:
    extension (c: C)
      def d: E = f
      def g: H = i
    end extension
//               ^ 4
  end B

  def f(a: A): B =
    a match
      case b =>
        c
//       ^ 8
      case _ =>
        None
//          ^ 8
  end f

  def g: A =
    if a then
      b
//     ^ 6
    end if
    c
//   ^ 4
  end g

  val a =
    b match
      case c =>
        d
//       ^ 8
    end match

  val a =
    for
      b <- c
//          ^ 6
    do
      d
//     ^ 6
    end for
    e
//   ^ 4
  end a

  def a =
    try
      b
//     ^ 6
    catch
      case c => d
//               ^ 6
    finally
      e
//     ^ 6
    end try
    f
//   ^ 4
  end a

  def a =
    while b do
      c
//     ^ 6
    end while
    while
      b
//     ^ 6
    do
      c

  def a = b.map: c =>
    d
    e

  def a =
    b.foreach: c =>
      d
//     ^ 6
    f
//   ^ 4
end Ends

given A: B with
  def c = d
  def e = f

class A extends B:
  this: C =>
  val d = e
//         ^ 2
end A
