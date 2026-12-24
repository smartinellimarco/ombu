run :: Int -> Effect Unit
run a = do
  -- below
  b <- f a
  case b of -- after
    1 -> g
    _ -> h
          ^ 4
  i [ a
    -- below
    , b
    ]
