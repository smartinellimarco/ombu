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
^^ @attribute
  ^^^^ @attribute
        ^^^^^^^ @keyword.function
                ^^^^^^^^^ @function
                           ^ @variable.parameter
                             ^ @punctuation.delimiter
                               ^ @type.builtin
                                       ^ @variable.parameter
                                         ^ @operator
                                                             ^^ @keyword
  induction n with
  ^^^^^^^^^ @keyword
              ^^^^ @keyword
  | zero => rfl
  ^ @punctuation.delimiter
    ^^^^ @variable
         ^^ @operator
            ^^^ @function.builtin
  | succ n ih => simp [ih, Nat.add_comm]
    ^^^^ @type.enum.variant
                 ^^^^ @function.builtin
                           ^^^^^^^^^^^^ @variable
-- note
^^^^^^^ @comment.line
/- block -/
^^^^^^^^^^^ @comment.block
structure Point (α : Type u) extends Bar where
^^^^^^^^^ @keyword.storage.type
          ^^^^^ @type
                 ^ @variable.parameter
                     ^^^^ @type.builtin
                          ^ @type.parameter
                             ^^^^^^^ @keyword
                                     ^^^ @type
                                         ^^^^^ @keyword
  x : α := 1.5
  ^ @variable.other.member
      ^ @variable.parameter
           ^^^ @constant.numeric.float
deriving Repr
^^^^^^^^ @keyword
inductive Tree (α : Type) where
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
  | leaf : Tree α
    ^^^^ @type.enum.variant
instance : Add Point where
^^^^^^^^ @keyword.storage.type
           ^^^ @type
  add a b := ⟨a.x, b⟩
  ^^^ @variable.other.member
      ^ @variable.parameter
                   ^ @variable.parameter
def main : IO Unit := do
^^^ @keyword.function
    ^^^^ @function
           ^^ @type.builtin
              ^^^^ @type.builtin
                      ^^ @keyword
  let mut x := "a\n"
  ^^^ @keyword.storage.type
      ^^^ @keyword.storage.modifier
          ^ @variable
               ^^ @string
                 ^^ @constant.character.escape
  for i in [1, 2] do
  ^^^ @keyword.control.repeat
        ^^ @keyword.control.repeat
            ^ @constant.numeric.integer
    if x == 'c' then IO.println s!"v {x}" else return ()
    ^^ @keyword.control.conditional
            ^^^ @constant.character
                ^^^^ @keyword.control.conditional
                     ^^^^^^^^^^ @function
                                ^^^ @string
                                     ^ @punctuation.special
                                          ^^^^ @keyword.control.conditional
                                               ^^^^^^ @keyword.control.return
  match y with
  ^^^^^ @keyword.control.conditional
  | some z => pure ()
              ^^^^ @function
  | none => sorry
            ^^^^^ @keyword.control.exception
#eval fact 5
^^^^^ @keyword.directive
noncomputable abbrev z := fun w => w
^^^^^^^^^^^^^ @keyword.storage.modifier
              ^^^^^^ @keyword.storage.type
                          ^^^ @keyword.function
                              ^ @variable.parameter
                                   ^ @variable.parameter
example : True := _
          ^^^^ @constant.builtin.boolean
                  ^ @variable.builtin
