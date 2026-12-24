pub type Cat {
  // below
  Cat(name: String, cuteness: Int)
}

type User { // after
  LoggedIn(name: String)
  Guest
}

pub opaque type Counter {
  // below
  Counter(value: Int)
}

pub type Headers = // after
  List(#(String, String))

type Headers =
  // below
  List(#(String, String))
