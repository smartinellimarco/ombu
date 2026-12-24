namespace N
^^^^^^^^^^^ @definition.module
          ^ @name

structure A (b : Nat) where
^ @class.around +1
^ @definition.struct +1
^ @fold +1
          ^ @name
            ^^^^^^^^^ @parameter.around
            ^^^^^^^^^ @parameter.inside
  c : Nat := 1
  ^ @name
  ^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^ @definition.field
  ^^^^^^^^^^^^ @entry.around
             ^ @entry.inside

inductive B
^ @class.around +2
^ @definition.type +2
^ @fold +2
          ^ @name
  | d
  ^ @class.inside +1
  ^^^ @definition.constant
  ^^^ @entry.around
    ^ @name
  | e (f : Nat)
  ^^^^^^^^^^^^^ @definition.constant
  ^^^^^^^^^^^^^ @entry.around
    ^ @name
      ^^^^^^^^^ @parameter.around
      ^^^^^^^^^ @parameter.inside

class G.{u} (α : Type u) where
^ @class.around +1
^ @definition.interface +1
^ @fold +1
      ^ @name
            ^^^^^^^^^^^^ @parameter.around
            ^^^^^^^^^^^^ @parameter.inside
                      ^ @parameter.around
                      ^ @parameter.inside
  h : α
  ^ @name
  ^^^^^ @class.inside
  ^^^^^ @definition.field
  ^^^^^ @entry.around

def i (j : Nat) {k} : Nat := [j, 1]
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
    ^ @name
      ^^^^^^^^^ @parameter.around
      ^^^^^^^^^ @parameter.inside
                ^^^ @parameter.around
                ^^^ @parameter.inside
                             ^^^^^^ @function.inside
                              ^ @entry.inside
                              ^^ @entry.around
                                 ^ @entry.around
                                 ^ @entry.inside

instance : G Nat where
^ @class.around +1
^ @fold +1
             ^^^ @parameter.around
             ^^^ @parameter.inside
                 ^ @fold +1
  h := 1
  ^^^^^^ @class.inside
  ^^^^^^ @entry.around
       ^ @entry.inside

theorem l : p ∧ q := by
^ @definition.function +1
^ @fold +1
^ @function.around +1
        ^ @name
                     ^ @fold +1
                     ^ @function.inside +1
  exact ⟨m, n⟩
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside

def o := fun (r : Nat) s => match r with
^ @definition.function +2
^ @fold +2
^ @function.around +2
    ^ @name
         ^ @function.around +2
         ^ @function.inside +2
             ^^^^^^^^^ @parameter.around
             ^^^^^^^^^ @parameter.inside
                       ^ @parameter.around
                       ^ @parameter.inside
                            ^ @fold +2
                            ^ @function.inside +2
  | 0 => s
  ^^^^^^^^ @entry.around
         ^ @entry.inside
  | t => u t
  ^^^^^^^^^^ @entry.around
         ^^^ @entry.inside
           ^ @parameter.around
           ^ @parameter.inside

-- one
^ @comment.around +1
^^^^^^ @comment.inside
-- two
^^^^^^ @comment.inside
axiom v : p
^^^^^^^^^^^ @definition.constant
      ^ @name
