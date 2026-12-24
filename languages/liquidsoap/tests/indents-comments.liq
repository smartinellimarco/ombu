def play(
  # below
  ~volume=0.5,
  song
) = # after
  gain =
    # below
    volume * 2.
  if # after
    gain > 1.
  then
    # below
    print("loud")
  elsif gain > 0.5 then # after
    print("fine")
  else
    # below
    print("quiet")
  end
  list.iter( # after
    fun (x) ->
      # below
      print(x),
    [ # after
      1,
      2
    ]
  )
%ifdef debug
  # below
  print("debug")
%endif # after
  for i = 0 to 10 do
    # below
    print(i)
  end
  while gain > 1. do # after
    lower()
  end
  try
    # below
    resolve(song)
  catch error do # after
    print(error)
  end
  on_end = {
    # below
    next()
  }
  begin # after
    skip()
  end
end

settings = {
  # below
  port = 8000,
  host = "localhost"
}
