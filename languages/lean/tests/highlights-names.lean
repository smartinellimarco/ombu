import Mathlib.Data.Nat
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^^^^^ @namespace
open Nat
^^^^ @keyword.control.import
     ^^^ @namespace
namespace Foo
^^^^^^^^^ @keyword
          ^^^ @namespace
/-- doc -/
^^^^^^^^^^ @comment.block.documentation
@[simp] theorem add_zero' (n : ℕ) (h : n = n) : n + 0 = n := by
^^^^^^ @attribute
        ^^^^^^^ @keyword.function
                ^^^^^^^^^ @function
                           ^ @variable.parameter
                               ^ @type.builtin
                                   ^ @variable.parameter
                                       ^ @variable.parameter
                                         ^ @operator
                                           ^ @variable.parameter
                                                ^ @variable.parameter
                                                  ^ @operator
                                                    ^ @constant.numeric.integer
                                                      ^ @operator
                                                        ^ @variable.parameter
                                                          ^^ @operator
                                                             ^^ @keyword
  induction n with
  ^^^^^^^^^ @function.builtin
            ^ @variable.parameter
              ^^^^ @keyword
  | zero => rfl
    ^^^^ @type.enum.variant
         ^^ @operator
            ^^^ @function.builtin
  | succ n ih => simp [ih, Nat.add_comm]
    ^^^^ @type.enum.variant
         ^ @variable.parameter
           ^^ @variable
              ^^ @operator
                 ^^^^ @function.builtin
                       ^^ @variable
                           ^^^^^^^^^^^^ @variable
-- note
^^^^^^^ @comment.line
/- block -/
^^^^^^^^^^^ @comment.block
structure Point (α : Type u) extends Bar where
^^^^^^^^^ @keyword.storage.type
          ^^^^^ @type
                 ^ @type.parameter
                     ^^^^ @type.builtin
                          ^ @type.parameter
                             ^^^^^^^ @keyword
                                     ^^^ @type
                                         ^^^^^ @keyword
  x : α := 1.5
  ^ @variable.other.member
      ^ @type.parameter
        ^^ @operator
           ^^^ @constant.numeric.float
deriving Repr
^^^^^^^^ @keyword
         ^^^^ @type
inductive Tree (α : Type) where
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
                ^ @type.parameter
                    ^^^^ @type.builtin
                          ^^^^^ @keyword
  | leaf : Tree α
    ^^^^ @type.enum.variant
           ^^^^ @type
                ^ @type.parameter
instance : Add Point where
^^^^^^^^ @keyword.storage.type
           ^^^ @type
               ^^^^^ @type
                     ^^^^^ @keyword
  add a b := ⟨a.x, b⟩
  ^^^ @function.method
      ^ @variable.parameter
        ^ @variable.parameter
          ^^ @operator
              ^^^ @variable
                   ^ @variable.parameter
def main : IO Unit := do
^^^ @keyword.function
    ^^^^ @function
           ^^ @type.builtin
              ^^^^ @type.builtin
                   ^^ @operator
                      ^^ @keyword
  let mut x := "a\n"
  ^^^ @keyword.storage.type
      ^^^ @keyword.storage.modifier
          ^ @variable
            ^^ @operator
               ^^ @string
                 ^^ @constant.character.escape
                   ^ @string
  for i in [1, 2] do
  ^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
            ^ @constant.numeric.integer
               ^ @constant.numeric.integer
                  ^^ @keyword.control.repeat
    if x == 'c' then IO.println s!"v {x}" else return ()
    ^^ @keyword.control.conditional
       ^ @variable
         ^^ @operator
            ^^^ @constant.character
                ^^^^ @keyword.control.conditional
                     ^^^^^^^^^^ @function
                                ^^^^^ @string
                                      ^ @variable
                                        ^ @string
                                          ^^^^ @keyword.control.conditional
                                               ^^^^^^ @keyword.control.return
  match y with
  ^^^^^ @keyword.control.conditional
        ^ @variable
          ^^^^ @keyword.control.conditional
  | some z => pure ()
    ^^^^ @type.enum.variant
         ^ @variable
           ^^ @operator
              ^^^^ @function.builtin
  | none => sorry
    ^^^^ @type.enum.variant
         ^^ @operator
            ^^^^^ @keyword.control.exception
#eval fact 5
^^^^^ @keyword.directive
      ^^^^ @function
           ^ @constant.numeric.integer
noncomputable abbrev z := fun w => w
^^^^^^^^^^^^^ @keyword.storage.modifier
              ^^^^^^ @keyword.storage.type
                     ^ @function
                       ^^ @operator
                          ^^^ @keyword.function
                              ^ @variable.parameter
                                ^^ @operator
                                   ^ @variable.parameter
example : True := _
^^^^^^^ @keyword.function
          ^^^^ @type.builtin
               ^^ @operator
                  ^ @variable.builtin
