module A where

open import B
             ^ 0 eof
  using (C; D
             ^ 4 eof
        ; E)

module _ {a} {A : Set a}
                        ^ 0 eof
         {b} where

  private variable
    x y : A

  f : ∀ {x} → A →
                       ^ 4 eof
      A → A
  f x y = g x
             ^ 2 eof
    where
    open M
    g : A

  g x with y
  ... | yes p =
    let z = x
        w = y
    in z
  ... | no q = do
    x ← y
    z

h : A
h = λ where
  a → b
  c → record
    { d = e
           ^ 6 eof
    ; f = g
    }
