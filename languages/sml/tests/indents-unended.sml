fun f [] = a
  | f (b :: c) = d

fun g (A b) = c
  | g d = e

fun h a = if b then c
          else d

val a =
  if b then c
  else d

datatype p
  = Q
     ^ 0 eof
  | R of int

fun s t =
  case t
    of Q => 1
             ^ 0 eof
     | R u => u
