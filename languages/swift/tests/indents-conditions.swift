struct A {
  func a(
    b: C
  ) throws -> X {
    body
  }
  func c(
    b: C
  )
  where A: B {
    body
  }
  func d(b: C)
  where
    A: B,
         ^ 2 eof
    C: D
  {
    body
  }
  init(
    b: C
  )
  where
    A: B
  {
    body
  }
  func f() {
    if
      a,
      b
//     ^ 6
    {
      c
    } else if a,
      let b = c.d(
        e
      ),
      f
//     ^ 6
    {
      b
    }
    guard
         ^ 4 eof
      let a,
      b
//     ^ 6
    else {
      return
    }
    guard let a = b,
      let c = d else {
                      ^ 8 eof
      return
    }
    while a,
      b
//     ^ 6
    {
      c
    }
  }
}
extension A: B
where
  A: B,
  C: D
{
  let a = 1
}
extension A where
  A: B,
  C: D
{
  let a = 1
}
extension A: B
where A: B {
  let a = 1
}
let a: B<
  C,
  D
> = [
  "a":
    "b",
  "c": d
]
func e(
  f:
    @escaping () -> G,
  h:
    I
) {
  a(b:
    c)
  let d =
    a ?? b
  let e = a
    ?? b
  a.b {
    c
  }
  .d {
    e
  }
}
func f(a: B,
       c: D) {
  g(a: b,
    c: d) {
    e
  }
}
