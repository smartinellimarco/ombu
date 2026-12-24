universe u v
^^^^^^^^ @keyword.storage.type
         ^ @type.parameter
           ^ @type.parameter
variable {α β : Type u} [inst : Monad m] (n : Nat) (m : Type → Type v)
^^^^^^^^ @keyword.storage.type
          ^ @type.parameter
            ^ @type.parameter
                ^^^^ @type.builtin
                     ^ @type.parameter
                         ^^^^ @variable.parameter
                                ^^^^^ @type
                                      ^ @variable
                                          ^ @variable.parameter
                                              ^^^ @type.builtin
                                                    ^ @type.parameter
                                                        ^^^^ @type.builtin
                                                             ^ @operator
                                                               ^^^^ @type.builtin
                                                                    ^ @type.parameter
class Functor' (f : Type u → Type v) : Type (max (u+1) v) where
^^^^^ @keyword.storage.type
      ^^^^^^^^ @type
                ^ @type.parameter
                    ^^^^ @type.builtin
                         ^ @type.parameter
                           ^ @operator
                             ^^^^ @type.builtin
                                  ^ @type.parameter
                                       ^^^^ @type.builtin
                                             ^^^ @function
                                                  ^ @variable
                                                   ^ @operator
                                                    ^ @constant.numeric.integer
                                                       ^ @variable
                                                          ^^^^^ @keyword
  map : {α β : Type u} → (α → β) → f α → f β
  ^^^ @variable.other.member
         ^ @variable.parameter
           ^ @variable.parameter
               ^^^^ @type.builtin
                    ^ @type.parameter
                       ^ @operator
                          ^ @variable.parameter
                            ^ @operator
                              ^ @variable.parameter
                                 ^ @operator
                                   ^ @type.parameter
                                     ^ @variable.parameter
                                       ^ @operator
                                         ^ @type.parameter
                                           ^ @variable.parameter
  size : f α → Nat := fun _ => 0
  ^^^^ @variable.other.member
         ^ @type.parameter
           ^ @type.parameter
             ^ @operator
               ^^^ @type.builtin
                   ^^ @operator
                      ^^^ @keyword.function
                          ^ @variable.builtin
                            ^^ @operator
                               ^ @constant.numeric.integer
structure Config extends Base, Other Nat where
^^^^^^^^^ @keyword.storage.type
          ^^^^^^ @type
                 ^^^^^^^ @keyword
                         ^^^^ @type
                               ^^^^^ @type
                                     ^^^ @type.builtin
                                         ^^^^^ @keyword
  make ::
  ^^^^ @constructor
  /-- How many -/
  ^^^^^^^^^^^^^^^ @comment.block.documentation
  count : Nat := 1
  ^^^^^ @variable.other.member
          ^^^ @type.builtin
              ^^ @operator
                 ^ @constant.numeric.integer
  next : count < 2
  ^^^^ @variable.other.member
         ^^^^^ @variable.other.member
               ^ @operator
                 ^ @constant.numeric.integer
  deriving Repr, BEq
  ^^^^^^^^ @keyword
           ^^^^ @type
                 ^^^ @type
inductive Tree.{w} (α : Type w) : Type w
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
                ^ @type.parameter
                    ^ @type.parameter
                        ^^^^ @type.builtin
                             ^ @type.parameter
                                  ^^^^ @type.builtin
                                       ^ @type.parameter
  | leaf
    ^^^^ @type.enum.variant
  | node (left : Tree α) (value : α) (right : Tree α)
    ^^^^ @type.enum.variant
          ^^^^ @variable.parameter
                 ^^^^ @type
                      ^ @type.parameter
                          ^^^^^ @variable.parameter
                                  ^ @type.parameter
                                      ^^^^^ @variable.parameter
                                              ^^^^ @type
                                                   ^ @type.parameter
def Tree.depth : Tree α → Nat
^^^ @keyword.function
    ^^^^^^^^^^ @function
                 ^^^^ @type
                      ^ @type.parameter
                        ^ @operator
                          ^^^ @type.builtin
  | .leaf => 0
    ^^^^^ @type.enum.variant
          ^^ @operator
             ^ @constant.numeric.integer
  | .node l _ r => max (go l) r.depth + 1
    ^^^^^ @type.enum.variant
          ^ @variable
            ^ @variable.builtin
              ^ @variable
                ^^ @operator
                   ^^^ @function
                        ^^ @function
                           ^ @variable
                              ^^^^^^^ @variable
                                      ^ @operator
                                        ^ @constant.numeric.integer
where
^^^^^ @keyword
  go t := t.depth
  ^^ @function
     ^ @variable.parameter
       ^^ @operator
          ^^^^^^^ @variable
termination_by t => sizeOf t
^^^^^^^^^^^^^^ @keyword
               ^ @variable
                 ^^ @operator
                    ^^^^^^ @function
                           ^ @variable
decreasing_by all_goals simp_wf
^^^^^^^^^^^^^ @keyword
              ^^^^^^^^^ @function.builtin
                        ^^^^^^^ @function.builtin
instance : Functor' Tree where
^^^^^^^^ @keyword.storage.type
           ^^^^^^^^ @type
                    ^^^^ @type
                         ^^^^^ @keyword
  map f t := t.map f
  ^^^ @function.method
      ^ @variable.parameter
        ^ @variable.parameter
          ^^ @operator
             ^^^^^ @function
                   ^ @variable.parameter
  size := { count := 1, next := by decide : Config }.count
  ^^^^ @variable.other.member
       ^^ @operator
            ^^^^^ @variable.other.member
                  ^^ @operator
                     ^ @constant.numeric.integer
                        ^^^^ @variable.other.member
                             ^^ @operator
                                ^^ @keyword
                                   ^^^^^^ @function.builtin
                                            ^^^^^^ @type
                                                     ^^^^^ @variable.other.member
example : ∀ x : α, ∃ y ∈ s, x ≠ y ∧ (fun z ↦ z) x = y := by simp
^^^^^^^ @keyword.function
          ^ @operator
            ^ @variable.parameter
                ^ @type.parameter
                   ^ @operator
                     ^ @variable.parameter
                       ^ @operator
                         ^ @variable
                            ^ @variable.parameter
                              ^ @operator
                                ^ @variable.parameter
                                  ^ @operator
                                     ^^^ @keyword.function
                                         ^ @variable.parameter
                                           ^ @operator
                                             ^ @variable.parameter
                                                ^ @variable.parameter
                                                  ^ @operator
                                                    ^ @variable.parameter
                                                      ^^ @operator
                                                         ^^ @keyword
                                                            ^^^^ @function.builtin
abbrev Pair := (Nat × String) × Array (Option ℕ)
^^^^^^ @keyword.storage.type
       ^^^^ @function
            ^^ @operator
                ^^^ @type.builtin
                    ^ @operator
                      ^^^^^^ @type.builtin
                              ^ @operator
                                ^^^^^ @type.builtin
                                       ^^^^^^ @type.builtin
                                              ^ @type.builtin
def big : Float := 1.5e3 + f.{u, v} (a := 0xff) 'c'
^^^ @keyword.function
    ^^^ @function
          ^^^^^ @type.builtin
                ^^ @operator
                   ^^^^^ @constant.numeric.float
                         ^ @operator
                           ^ @function
                              ^ @type.parameter
                                 ^ @type.parameter
                                     ^ @variable.parameter
                                       ^^ @operator
                                          ^^^^ @constant.numeric.integer
                                                ^^^ @constant.character
