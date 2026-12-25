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

func h() {
  switch a {
  case .b(let c)
  where c == d:
    // e
    #if canImport(F)
    f()
    #endif
          ^ 4
  case .g:
    h()
    // i
  default:
    j()
    // k
  }
}
