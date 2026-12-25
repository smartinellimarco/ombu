data A a where
  B :: Int -> A Int
  C :: A Bool

type family F a where
  F Int = Bool
  F a = a

f =
  g
   ^ 0 eof
    <$> a
    <*> b
    <*> c

h = do
  let i = 1
  let j = 2
           ^ 2 eof
      k = 3
      l = 4
           ^ 6
  m
   ^ 2 eof
    i
    j
