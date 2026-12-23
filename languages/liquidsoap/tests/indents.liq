def play(
  ~volume=0.5,
  song
) =
  gain =
    volume * 2.
  if
    gain > 1.
  then
    print("loud")
  elsif gain > 0.5 then
    print("fine")
  else
    print("quiet")
  end
  list.iter(
    fun (x) ->
      print(x),
    [
      1,
      2
    ]
  )
%ifdef debug
  print("debug")
%endif
  for i = 0 to 10 do
    print(i)
  end
  while gain > 1. do
    lower()
  end
  try
    resolve(song)
  catch error do
    print(error)
  end
  on_end = {
    next()
  }
  begin
    skip()
  end
end

settings = {
  port = 8000,
  host = "localhost"
}
