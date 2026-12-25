theorem a {α : Type}
    [Monad m] [LawfulMonad m]
    [Iterator α m β]
    {b : α} :
    b = b := by
  rfl

def c :=
  f
   ^ 2 eof
    (a := 1)
    (b := 2)

def d : MetaM Unit := do
  let e := {
    f := 1
  }
  g e
