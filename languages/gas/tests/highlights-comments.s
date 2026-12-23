# one
^^^^^ @comment.line
@ one
^^^^^ @comment.line
; one
^^^^^ @comment.line
// one
^^^^^^ @comment.line
add r0, r1 @ two
^^^ @keyword.operator
    ^^ @variable.builtin
        ^^ @variable.builtin
           ^^^^^ @comment.line
add r0, #1 @ two
^^^ @keyword.operator
    ^^ @variable.builtin
         ^ @constant.numeric.integer
           ^^^^^ @comment.line
add a0, a1 # two
^^^ @keyword.operator
    ^^ @variable.builtin
        ^^ @variable.builtin
           ^^^^^ @comment.line
add a0, a1 #two words
^^^ @keyword.operator
    ^^ @variable.builtin
        ^^ @variable.builtin
           ^^^^^^^^^^ @comment.line
nop; nop
^^^ @keyword.operator
     ^^^ @keyword.operator
nop             ; two
^^^ @keyword.operator
                ^^^^^ @comment.line
name@PLT = 1
^^^^ @keyword.operator
    ^^^^ @attribute
         ^ @operator
           ^ @constant.numeric.integer
.type a, @object
^^^^^ @keyword.directive
      ^ @label
         ^^^^^^^ @attribute
.type a, %function
^^^^^ @keyword.directive
      ^ @label
         ^^^^^^^^^ @attribute
