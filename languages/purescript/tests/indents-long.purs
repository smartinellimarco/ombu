module A
        ^ 0 eof
  ( class B
  , c
  ) where

instance d ::
  ( E a
  , F b
  ) =>
  G (H a) where
  i _ = j

k :: Int
k = do
  assert "a" $
    b == c
  let
    d = e
  if f then g
  else h
  where
       ^ 4 eof
  l = m

l a =
  if a then
    b
  else if c then
    d
  else
    e

class M :: Type -> Constraint
class N a <= M a where
  n :: a
