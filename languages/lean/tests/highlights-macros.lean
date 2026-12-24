import Lean
^^^^^^ @keyword.control.import
       ^^^^ @namespace
open Lean Meta Elab in
^^^^ @keyword.control.import
     ^^^^ @namespace
          ^^^^ @namespace
               ^^^^ @namespace
                    ^^ @keyword
set_option maxHeartbeats 400000 in
^^^^^^^^^^ @keyword.directive
           ^^^^^^^^^^^^^ @variable.other.member
                         ^^^^^^ @constant.numeric.integer
                                ^^ @keyword
@[simp, to_additive (attr := norm_cast) "A name"]
^^^^^^ @attribute
        ^^^^^^^^^^^ @attribute
                     ^^^^ @variable.parameter
                          ^^ @operator
                             ^^^^^^^^^ @variable
                                        ^^^^^^^^ @string
private noncomputable def x := 1
^^^^^^^ @keyword.storage.modifier
        ^^^^^^^^^^^^^ @keyword.storage.modifier
                      ^^^ @keyword.function
                          ^ @function
                            ^^ @operator
                               ^ @constant.numeric.integer
attribute [local simp] foo bar
^^^^^^^^^ @keyword.directive
           ^^^^^ @keyword.storage.modifier
                 ^^^^ @attribute
                       ^^^ @variable
                           ^^^ @variable
open scoped Nat
^^^^ @keyword.control.import
     ^^^^^^ @keyword
            ^^^ @namespace
open Nat hiding add_comm
^^^^ @keyword.control.import
     ^^^ @namespace
         ^^^^^^ @keyword
                ^^^^^^^^ @namespace
namespace A.B
^^^^^^^^^ @keyword
          ^^^ @namespace
section
^^^^^^^ @keyword
mutual
^^^^^^ @keyword
end
^^^ @keyword
end A.B
^^^ @keyword
    ^^^ @namespace
#check (1 : Nat)
^^^^^^ @keyword.directive
        ^ @constant.numeric.integer
            ^^^ @type.builtin
#eval show IO Unit from do println! "a"
^^^^^ @keyword.directive
      ^^^^ @keyword
           ^^ @type.builtin
              ^^^^ @type.builtin
                   ^^^^ @keyword
                        ^^ @keyword
                           ^^^^^^^^ @function.builtin
                                    ^^^ @string
syntax:50 "mk" term,* : term
^^^^^^ @keyword.directive
       ^^ @constant.numeric.integer
          ^^^^ @string
               ^^^^ @variable
                    ^ @operator
                        ^^^^ @type
macro_rules
^^^^^^^^^^^ @keyword.directive
  | `(mk $x, $xs,*) => `(foo $x [$xs,*])
      ^^ @function
         ^^ @variable.parameter
             ^^^^^ @variable.parameter
                    ^^ @operator
                         ^^^ @function
                             ^^ @variable.parameter
                                 ^^^^^ @variable.parameter
  | `(mk) => `(tactic| exact $(quote 1))
      ^^ @variable
          ^^ @operator
                       ^^^^^ @function.builtin
                               ^^^^^ @function
                                     ^ @constant.numeric.integer
notation:65 a " +++ " b => HAppend.hAppend a b
^^^^^^^^ @keyword.directive
         ^^ @constant.numeric.integer
            ^ @variable
              ^^^^^^^ @string
                      ^ @variable
                        ^^ @operator
                           ^^^^^^^^^^^^^^^ @function
                                           ^ @variable
                                             ^ @variable
infixl:65 " ⊕⊕ " => Sum
^^^^^^ @keyword.directive
       ^^ @constant.numeric.integer
          ^^^^^^ @string
                 ^^ @operator
                    ^^^ @type.builtin
elab "trace" s:str : tactic => logInfo s
^^^^ @keyword.directive
     ^^^^^^^ @string
             ^ @variable
               ^^^ @type
                     ^^^^^^ @type
                            ^^ @operator
                               ^^^^^^^ @function
                                       ^ @variable
initialize ext : Ext ← mkExt `foo.bar
^^^^^^^^^^ @keyword.directive
           ^^^ @variable
                 ^^^ @type
                     ^ @operator
                       ^^^^^ @function
                             ^^^^^^^^ @string.special.symbol
deriving instance Repr for A
^^^^^^^^ @keyword
         ^^^^^^^^ @keyword.storage.type
                  ^^^^ @type
                       ^^^ @keyword
                           ^ @type
theorem b : ``Nat.succ = `a := sorry
^^^^^^^ @keyword.function
        ^ @function
            ^^^^^^^^^^ @string.special.symbol
                       ^ @operator
                         ^^ @string.special.symbol
                            ^^ @operator
                               ^^^^^ @keyword.control.exception
