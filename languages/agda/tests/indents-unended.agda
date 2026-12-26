module A where

module _
  (b : C) where

  f = do
    g
    where
    h : D
    h = g

record E {a} (F : Set a) : Set a where
  constructor i; field
    j : F

k =
  let
    l = m
  in l
