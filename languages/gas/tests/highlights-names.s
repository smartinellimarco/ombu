# c
^^^ @comment.line
/* d */
^^^^^^^ @comment.block
.globl main
^^^^^^ @keyword.directive
       ^^^^ @label
.section .text
^^^^^^^^ @keyword.directive
         ^^^^^ @namespace
main:
^^^^ @label
    pushq %rbp
    ^^^^^ @keyword.operator
          ^^^^ @variable.builtin
    movq $5, -8(%rbp,%rax,4)
    ^^^^ @keyword.operator
          ^ @constant.numeric.integer
             ^ @operator
              ^ @constant.numeric.integer
                ^^^^ @variable.builtin
                     ^^^^ @variable.builtin
                          ^ @constant.numeric.integer
    call printf@PLT
    ^^^^ @keyword.operator
         ^^^^^^ @function
               ^^^^ @attribute
    jne .LC0
    ^^^ @keyword.operator
        ^^^^ @label
.type main, @function
^^^^^ @keyword.directive
      ^^^^ @label
            ^^^^^^^^^ @attribute
.LC0:
^^^^ @label
    .string "hi"
    ^^^^^^^ @keyword.directive
            ^^^^ @string
x = 1 + 2
^ @constant
  ^ @operator
    ^ @constant.numeric.integer
      ^ @operator
        ^ @constant.numeric.integer
rep movsb
^^^ @keyword.storage.modifier
    ^^^^^ @keyword.operator
