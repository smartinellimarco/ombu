run :: Int -> Effect Unit
run a = do
  b <- f a
  case b of
    1 -> g
    _ -> h
--        ^ 4
  i [ a
    , b
    ]
