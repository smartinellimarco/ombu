main : IO ()
main = do
  b <- f a
  case b of
    1 => g
    _ => h
--        ^ 4
  i b
