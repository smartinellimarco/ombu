#derive(Show)
struct A {
  // below
  b : C
}

pub impl[ // after
  A : B,
] Show for (
  // below
  A,
  B,
) with fn output(self) { // after
  let a = self
  a
  .b()
  .c(
    // below
    d,
  )
}

pub extern "js" fn b(c : D) -> E = // after
  #|(n) => {

fn c() -> D {
  // below
  e( // after
    f=(
      // below
      #|g
    ),
  )
  let h = i && // after
    j
  if k == l &&
    // below
    m {
    n
  }
  let o = p // after
    .q()
  try r() catch {
    // below
    S => // after
      t
  }
  let u = lexscan v {
    // below
    re"^w" => 1
  }
}

suberror X { // after
  Y
}
