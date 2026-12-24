inductive Exp
  | hole
with
  @[computed_field] size : Exp → Nat
                                      ^ 2 eof
    | .hole => 1

  b : Exp → Nat := fun _ => 1
  deriving A

inductive B where
  | hole
with
  @[computed_field]
  size : Exp → Nat
    | .hole => 1
