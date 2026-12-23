data A : Set where
  b : A
  c : A

postulate
  d : A

record E : Set where
  field
    f : A

g : A
g =
  b
