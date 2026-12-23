theorem a (b : Nat) :
--                                       ^ 2
    b = b := by
  induction b with
  | zero =>
    rfl
--                                       ^ 4
  | succ n ih =>
    simp [
      ih
    ]

def main : IO Unit := do
  let x := 1
  if x then
    y
  else
    z

inductive T where
  | a : T
  | b : T
