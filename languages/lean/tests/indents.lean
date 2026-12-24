theorem a (b : Nat) :
--                                       ^ 4
    b = b := by
  induction b with
  | zero =>
    rfl
--                                       ^ 4
  | succ n ih =>
    simp [
      ih
    ]

theorem b (c : Nat)
--                                       ^ 2
    (d : c = 1) : c = 1 := by
  -- a comment
  have e : c = 1 :=
    d
--                                       ^ 4
  have f : c = 1 := by
    exact e
--                                       ^ 4
  · cases c with
    | zero => done
    | succ n =>
      omega
--                                       ^ 6
  · first
    | done
    | rfl
--                                       ^ 4
  calc c
    _ = 1 := by
      simp
--                                       ^ 6
    _ = 1 := rfl

def main : IO Unit := do
  let x := 1
  if x then
    y
  else if z then
    w
  else
    z
--                                       ^ 4
  for a in b do
    c
--                                       ^ 4
  match x with
  | 0 => y
  | n =>
    z
--                                       ^ 4
  try
    a
  catch e =>
    b
--                                       ^ 4
  let go := fun n =>
    n
--                                       ^ 4
  foo a
    b

inductive T where
  | a : T
  | b : T

/-- A
      text -/
@[simp]
structure S (a : Nat)
--                                       ^ 2
    (b : Nat) where
  /-- One -/
  c : Nat := 1
--                                       ^ 4
  d : Nat

open Nat in
instance : A S where
  one := by
    simp
--                                       ^ 4
  two x :=
    { c := x
      d := x }

def c : Nat → Nat
  | 0 => 1
  | n + 1 =>
    go n
--                                       ^ 4
where
  go n :=
    n
--                                       ^ 4
termination_by n => n
decreasing_by
  simp

def d := {
  a := 1
  b := fun x =>
    x
}
