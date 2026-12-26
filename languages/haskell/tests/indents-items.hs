tests = do
  let options =
        defaults
                ^ 2 eof
          { name =
              "a"
          , level =
              if quiet
                then
                  0
                   ^ 18
                else
                  1
          }
  let run = withSomething $
        \path -> print path
  sequence
          ^ 2 eof
    [ testCase "a" $ do
        a <- b
        c
    , testCase "b" $
        d e
    , do
        f
    , case g of
        A -> h
    ]
     ^ 4
  forM_ options
               ^ 2 eof
    ( print
           ^ 6 eof
        1
        2
    )

data A = A
  { a :: Int
  , b ::
      Maybe Int
  }
