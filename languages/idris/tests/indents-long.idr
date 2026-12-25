module A

public export %inline
Eq B where
  a == b = c

export
D e => D f where
  g = h

public export
interface D e where
  constructor F
  g : e -> e

public export
data I : (0 p : a -> Type) -> Type where
  Nil : I p

data J = K
          ^ 0 eof
       | L

public export
record M {0 t : Type} u where
  constructor N
  0 a : t

export
total
f : (l, m : Nat) ->
  l = m
f a b
  = c
     ^ 0 eof
  where
    c : Nat
    c = if a
           then b
           else d

f a b =
  if a then
    b
  else if c then
    d
  else
    e

k : IO ()
k = do
  Just l <- m
             ^ 2 eof
    | _ => n
  let o = p
           ^ 2 eof
      q = r
  when (s /= t) $
    u "v"
  w

k = do a
       b
