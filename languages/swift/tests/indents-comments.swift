func Test() {
  // below
  if true { // after
    return
  } else if true {
    // below
    return
  }

  switch x {
  case "1": // after
    print("x")
              ^ 4
  default:
    // below
    print("y")
              ^ 4
  @unknown default: // after
    print("z")
              ^ 4
  }

  for a in b {
  }

  while true{
  }

  repeat {

  } while (true)

  guard let name = person["name"] else {
    // below
    return
  }

  return ( // after
    x + 1
  )
}
