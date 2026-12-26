module A where

data A
  = B
--   ^ 2 eof
      { c :: D
      , e :: F
      }
  | G

f
  :: forall a
   . B a
  => { b :: Int
     , c :: D
     }
  -> Maybe
--        ^ 2 eof
       { d :: E
       }
--      ^ 2
f a
  | b
  , c@{ d } <- e =
      g
        [ h i
--           ^ 8 eof
            j
        , k
        ]
      where
      l = m
--         ^ 6
  | otherwise =
      let
        n = o
--           ^ 8 eof
          { p = q
--               ^ 10 eof
              r
          , s { t = u }
          }
      in
        v

g = do
  let
    a = b $
      c
--     ^ 4
  { d, e } /\ f@{ h } <- i
  j k
--   ^ 2 eof
    ( l m
--       ^ 6 eof
        n
    )
--   ^ 2 eof
    \o ->
      p
  q
    # r
    # s

-- ----
-- t
-- ----

-- | u
u = v `w x` y
  --: z
