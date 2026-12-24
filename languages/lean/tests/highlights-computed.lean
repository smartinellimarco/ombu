inductive Exp
^^^^^^^^^ @keyword.storage.type
          ^^^ @type
  | hole
    ^^^^ @type.enum.variant
with
^^^^ @keyword
  @[computed_field] size : Exp → Nat
  ^^^^^^^^^^^^^^^^ @attribute
                    ^^^^ @function
                           ^^^ @type
                               ^ @operator
                                 ^^^ @type.builtin
    | .hole => 1
      ^^^^^ @type.enum.variant
            ^^ @operator
               ^ @constant.numeric.integer

section
^^^^^^^ @keyword
  open Nat (add)
  ^^^^ @keyword.control.import
       ^^^ @namespace
            ^^^ @variable

  macro_rules | `($i#'$p) => `(f $i ``$p)
  ^^^^^^^^^^^ @keyword.directive
                  ^^ @variable.parameter
                    ^^ @operator
                      ^^ @variable.parameter
                          ^^ @operator
                               ^ @function
                                 ^^ @variable.parameter
                                    ^^^^ @string.special.symbol

  @[simp] def a : T := do
  ^^^^^^ @attribute
          ^^^ @keyword.function
              ^ @function
                  ^ @type
                    ^^ @operator
                       ^^ @keyword
    `(def b := 1
      ^^^ @keyword.function
          ^ @function
            ^^ @operator
               ^ @constant.numeric.integer
      @[inline] def $c:ident.{$u,*} := $d:term.*)
      ^^^^^^^^ @attribute
                ^^^ @keyword.function
                    ^^^^^^^^ @variable.parameter
                              ^^^^ @variable.parameter
                                    ^^ @operator
                                       ^^^^^^^^^ @variable.parameter
end
^^^ @keyword
