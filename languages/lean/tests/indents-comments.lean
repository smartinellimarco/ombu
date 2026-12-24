inductive Exp
  -- below
  | hole
with -- after
  @[computed_field] size : Exp → Nat
    -- below
    | .hole => 1

  b : Exp → Nat := fun _ => 1
  deriving A

inductive B where -- after
  | hole
with
  -- below
  @[computed_field]
  size : Exp → Nat -- after
    | .hole => 1
