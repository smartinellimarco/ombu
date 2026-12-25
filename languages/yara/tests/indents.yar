rule A {
  meta:
    b = "c"
//         ^ 4
  strings:
    $d = {
      E2
    }
//   ^ 4
  condition:
    $d and (
      a
    )
}
