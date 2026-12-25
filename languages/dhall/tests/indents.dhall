let zip
    : ∀(a : Type) → List a
    = λ(a : Type) →
      λ(xs : List a) →
        let ixs =
                 ^ 14 eof
              List/indexed
                          ^ 8 eof
                a
                 ^ 8 eof
                xs

        in  { a =
                 ^ 16 eof
                f xs
            , b = [ 1
                  , 2
                  ]
            , c = g { a = 1, b = 2 } ixs
            }

let e =
       ^ 6 eof
        missing
               ^ 0 eof
          sha256:35212fcbe1e60cb95b033a4a9c6e45befca4a298aa9919915999d09e69ddced1
      ? ./e.dhall

let f =
       ^ 6 eof
        assert
      :   zip
             ^ 8 eof
            Text
                ^ 6 eof
            ( λ(b : Type) →
                              ^ 14 eof
                b
            )
        ≡ [ 1 ]

let g =
       ^ 6 eof
      if    b
      then  1
      else  2

in  zip
