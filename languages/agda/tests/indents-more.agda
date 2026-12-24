module A where

open import B
  using (C; D
        ; E)

module _ {a} {A : Set a}
         {b} where

  private variable
    x y : A

  f : ∀ {x} → A →
      A → A
  f x y = g x
  --         ^ 2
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
    ; f = g
    }
