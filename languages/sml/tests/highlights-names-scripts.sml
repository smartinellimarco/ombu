Theory foo[bare]
^^^^^^ @keyword.control.import
       ^^^ @namespace
           ^^^^ @attribute
Ancestors bar list[qualified]
^^^^^^^^^ @keyword.control.import
          ^^^ @namespace
              ^^^^ @namespace
                   ^^^^^^^^^ @attribute
Libs fooLib[alias=F]
^^^^ @keyword.control.import
     ^^^^^^ @namespace
            ^^^^^ @attribute
                 ^ @operator
                  ^ @variable

Theorem a_thm[simp,local]:
^^^^^^^ @keyword.storage.type
        ^^^^^ @function
              ^^^^ @attribute
                   ^^^^^ @attribute
  a = b
  ^ @variable
    ^ @operator
      ^ @variable
Proof[exclude_simps = c d]
^^^^^ @keyword
      ^^^^^^^^^^^^^ @attribute
                    ^ @operator
                      ^ @variable
                        ^ @variable
  rw [a_def] \\ gvs []
  ^^ @function
      ^^^^^ @variable
             ^^ @variable
                ^^^ @variable
QED
^^^ @keyword

Theorem b = REFL “x:num”
^^^^^^^ @keyword.storage.type
        ^ @function
          ^ @operator
            ^^^^ @function
                 ^ @string.special
                  ^ @variable
                    ^^^ @type.builtin
                       ^ @string.special
Triviality c: T Proof simp [] QED
^^^^^^^^^^ @keyword.storage.type
           ^ @variable
              ^^^^^^^^^^^^^^^^^^^ @string.special

Definition f_def[nocompute]:
^^^^^^^^^^ @keyword.storage.type
           ^^^^^ @function
                 ^^^^^^^^^ @attribute
  f x = x
  ^ @function
    ^ @variable
      ^ @operator
        ^ @variable
Termination
^^^^^^^^^^^ @keyword
  WF_REL_TAC ‘$<’
  ^^^^^^^^^^ @function
             ^ @string.special
              ^^ @function
                ^ @string.special
End
^^^ @keyword

Datatype: tree = Leaf | Node tree End
^^^^^^^^ @keyword.storage.type
          ^^^^ @type
               ^ @operator
                 ^^^^ @type.enum.variant
                      ^ @operator
                        ^^^^ @type.enum.variant
                             ^^^^ @type
                                  ^^^ @type
Overload "+"[local] = “plus”
^^^^^^^^ @keyword.storage.type
         ^^^ @string
             ^^^^^ @attribute
                    ^ @operator
                      ^ @string.special
                       ^^^^ @variable
                           ^ @string.special
Type t = “:num list”
^^^^ @keyword.storage.type
     ^ @type
       ^ @operator
         ^ @string.special
           ^^^ @type.builtin
               ^^^^ @type.builtin
                   ^ @string.special
Quote p = lang$q:
^^^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^^ @function
  any text
  ^^^^^^^^ @string.special
End
^^^ @keyword

Resume a_thm[left]:
^^^^^^ @keyword
       ^^^^^ @function
             ^^^^ @attribute
  simp []
  ^^^^ @function
QED
^^^ @keyword
Finalise a_thm
^^^^^^^^ @keyword
         ^^^^^ @function
val Theorem = def (#(FILE), #(LINE));
^^^ @keyword.storage.type
    ^^^^^^^ @type.enum.variant
            ^ @operator
              ^^^ @function
                   ^^^^^^^ @constant.macro
                            ^^^^^^^ @constant.macro
prim_val catch : bool -> unit = 1 "sys_catch";
^^^^^^^^ @keyword.storage.type
         ^^^^^ @function
                 ^^^^ @type.builtin
                      ^^ @operator
                         ^^^^ @type.builtin
                              ^ @operator
                                ^ @constant.numeric.integer
                                  ^^^^^^^^^^^ @string
