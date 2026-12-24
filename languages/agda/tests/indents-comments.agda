module A where

open import B
  -- below
  using (C; D -- after
                      ^ 4 eof
        ; E)

module _ {a} {A : Set a}
         -- below
         {b} where

  private variable -- after
    x y : A

  f : ∀ {x} → A →
      -- below
      A → A
  f x y = g x -- after
                      ^ 2 eof
    where
    open M
    g : A

  g x with y
  ... | yes p =
    -- below
    let z = x -- after
        w = y
    in z
  ... | no q = do
    -- below
    x ← y
    z

h : A
h = λ where -- after
  a → b
  c → record
    -- below
    { d = e
           ^ 6 eof
    ; f = g
    }
