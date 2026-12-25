fun a b c =
  if b andalso
     c andalso
     d b
  then 1
  else 2

fun e f =
  g f = 1 andalso
  h f = 2 andalso
  i f = 3

fun j k =
  (k orelse
   l) andalso
  m
