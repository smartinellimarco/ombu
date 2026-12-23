val sin = _import "sin" public pure: real -> real;
^^^ @keyword.storage.type
    ^^^ @variable
        ^ @operator
          ^^^^^^^ @keyword.directive
                  ^^^^^ @string
                        ^^^^^^ @attribute
                               ^^^^ @attribute
                                     ^^^^ @type.builtin
                                          ^^ @operator
val (get, set) = _symbol "count" private: (unit -> int) * (int -> unit);
     ^^^ @variable
          ^^^ @variable
                 ^^^^^^^ @keyword.directive
                         ^^^^^^^ @string
                                 ^^^^^^^ @attribute
                                           ^^^^ @type.builtin
                                                   ^^^ @type.builtin
                                                        ^ @operator
val run = _import * : pointer -> unit;
    ^^^ @variable
                      ^^^^^^^ @type
val size = _const "SIZE": int;
    ^^^^ @variable
           ^^^^^^ @keyword.directive
                  ^^^^^^ @string
val debug = _command_line_const "debug": bool = false;
    ^^^^^ @variable
            ^^^^^^^^^^^^^^^^^^^ @keyword.directive
                                ^^^^^^^ @string
                                         ^^^^ @type.builtin
                                                ^^^^^ @constant.builtin.boolean
val () = _export ("on_exit", quit)
         ^^^^^^^ @keyword.directive
                  ^^^^^^^^^ @string
                             ^^^^ @variable
_overload 2 + : 'a * 'a -> 'a
^^^^^^^^^ @keyword.storage.type
          ^ @constant.numeric.integer
            ^ @operator
                ^ @type.parameter
                 ^ @type.parameter
as Int.+
^^ @keyword
   ^^^ @namespace
and Real.+
^^^ @keyword
    ^^^^ @namespace
val one = _Big {digits = 1}
    ^^^ @variable
          ^^^^ @function
                ^^^^^^ @variable.other.member
                         ^ @constant.numeric.integer
fun f () = let with r val x = 1 in x end
^^^ @keyword.function
    ^ @function
           ^^^ @keyword
               ^^^^ @keyword
                    ^ @variable
                          ^ @variable
                                ^^ @keyword
                                     ^^^ @keyword
val terms = [“x:num”, ``!x. x = 1``, Term `p /\ q`]
    ^^^^^ @variable
             ^^^^^^^ @string.special
                      ^^^^^ @string.special
                            ^ @string.special
                              ^ @string.special
                                ^^^ @string.special
                                     ^^^^ @function
                                          ^^ @string.special
                                             ^^ @string.special
                                                ^^ @string.special
