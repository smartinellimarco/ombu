let f = fun x =>
  # below
  x
in
{ # after
  key3 = {
    # below
    key4 | Number = 4,
  },
  a = [ # after
    2,
  ],
  b =
    # below
    if c then # after
      d
    else
      # below
      e,
  g = h |> match { # after
    'A => 1,
    'B =>
      # below
      2,
  },
}
