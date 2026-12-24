---- MODULE A ----
     ^^^^^^ @keyword.control.import
            ^ @namespace
a \mod b == c
^ @variable.parameter
  ^^^^ @operator
       ^ @variable.parameter
         ^^ @operator
            ^ @variable
THEOREM D == P(E!@!++) BY DEF F!\oplus
^^^^^^^ @keyword
        ^ @constant
          ^^ @operator
             ^ @function
               ^ @namespace
                   ^^ @operator
                       ^^ @keyword
                          ^^^ @keyword
                              ^ @namespace
                                ^^^^^^ @operator
(*
^^ @comment.block
--algorithm G {
^^^^^^^^^^^ @keyword.function
            ^ @namespace
  variables h = 1, {
  ^^^^^^^^^ @keyword.storage.type
            ^ @variable.other.member
                ^ @constant.numeric.integer
    either { skip } ; or { goto "Done" } ;
    ^^^^^^ @keyword.control.conditional
             ^^^^ @keyword.control
                      ^^ @keyword.control.conditional
                           ^^^^ @keyword.control
                                ^^^^^^ @string
    if (h) { skip } ; else { skip }
    ^^ @keyword.control.conditional
        ^ @variable.other.member
             ^^^^ @keyword.control
                      ^^^^ @keyword.control.conditional
                             ^^^^ @keyword.control
  }
}
*)
^^ @comment.block
====
