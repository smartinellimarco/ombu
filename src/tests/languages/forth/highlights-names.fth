\ c
^^^ @comment.line
( d )
^^^^^ @comment.block
: sq ( n -- n ) dup * ;
^ @keyword.function
  ^^ @function
     ^^^^^^^^^^ @comment.block.documentation
                ^^^ @function.builtin
                    ^ @operator
                      ^ @keyword.function
variable x
^^^^^^^^ @keyword.storage.type
         ^ @variable
10 constant y
^^ @constant.numeric.integer
            ^ @variable
: f 10 0 do i . loop if ." hi" else drop then begin 1 until exit ;
         ^^ @keyword.control.repeat
            ^ @function.builtin
              ^ @function.builtin
                ^^^^ @keyword.control.repeat
                     ^^ @keyword.control.conditional
                        ^^^^^^ @string
                               ^^^^ @keyword.control.conditional
                                         ^^^^ @keyword.control.conditional
                                                      ^^^^^ @keyword.control.repeat
                                                            ^^^^ @keyword.control.return
x @ sq x !
^ @variable
  ^ @function.builtin
    ^^ @function
$FF 1.5e0
^^^ @constant.numeric.integer
    ^^^^^ @constant.numeric.float
