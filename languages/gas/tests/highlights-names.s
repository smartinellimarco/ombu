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
^^^^^ @label
    pushq %rbp
    ^^^^^ @keyword.operator
          ^^^^ @variable.builtin
    movq $5, -8(%rbp,%rax,4)
         ^ @punctuation.special
          ^ @constant.numeric.integer
             ^^ @constant.numeric.integer
    call printf@PLT
         ^^^^^^ @function
               ^^^^ @attribute
    jne .LC0
        ^^^^ @label
.type main, @function
            ^^^^^^^^^ @type
.LC0:
    .string "hi"
            ^^^^ @string
x = 1 + 2
^ @variable
      ^ @operator
rep movsb
^^^ @keyword.storage.modifier
    ^^^^^ @keyword.operator
