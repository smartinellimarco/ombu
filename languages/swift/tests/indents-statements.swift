func Test() {
  if true {
    return
  } else if true {
    return
  }

  switch x {
  case "1":
    print("x")
              ^ 4
  default:
    print("y")
//            ^ 4
  @unknown default:
    print("z")
//            ^ 4
  }

  for a in b {
  }

  while true{
  }

  repeat {

  } while (true)

  guard let name = person["name"] else {
    return
  }

  return (
    x + 1
  )
}
