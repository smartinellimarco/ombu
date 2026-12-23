rule A {
  meta:
    b = "c"
  strings:
    $d = {
      E2
    }
  condition:
    $d and (
      a
    )
}
