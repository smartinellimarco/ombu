let zip
    : ∀(a : Type) → List a
    = λ(a : Type) →
      λ(xs : List a) →
        let ixs =
                 ^ 16 eof
              List/indexed
                a
                xs

        in  { a =
                f xs
            , b = [ 1
                  , 2
                  ]
            , c = g { a = 1, b = 2 } ixs
            }

let e =
        missing
          sha256:35212fcbe1e60cb95b033a4a9c6e45befca4a298aa9919915999d09e69ddced1
      ? ./e.dhall

let f =
        assert
      :   zip
             ^ 8 eof
            Text
            ( λ(b : Type) →
                              ^ 14 eof
                b
            )
             ^ 12
        ≡ [ 1 ]

let g =
       ^ 8 eof
      if    b
      then  1
      else  2

in  zip
