let f = function
  | A -> b
  | B -> c

let g =
  a
  >>= function
  | A -> b
  | B -> c

let h =
  Foo.bar
    ~baz:
      (Foo.baz
         a)
    [ Foo.bar "a" ~b:(function
        | A -> b)
    ]

let i =
  [ Foo.bar
      "a"
  ]

let j =
  if
    a
  then b
  else c
