theorem abc
    (a : b) : c := by
  · rw [d]
    simpa [e] using
      f

attribute [simp]
  a b

macro_rules
  | `(a) => `(b)

elab_rules : tactic
  | `(a) => b

def f := do
  let some a ← b c
    | d
  let `(a) := b
    | d
  let e ← match a with
    | b => c
             ^ 4
  g fun
    | a => b
