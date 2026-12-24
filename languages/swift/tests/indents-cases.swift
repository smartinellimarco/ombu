func g() {
  switch a {
  case 1:
    b()
    c()
       ^ 4
  case 2:
    d()
    return
  default:
    e()
    f()
       ^ 4
  }
}
