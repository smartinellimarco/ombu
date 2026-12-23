/* one
^ @comment.around +1
^ @comment.inside +1
^ @fold +1
 * two */
# one
^^^^^ @comment.around
^^^^^ @comment.inside
# two
^^^^^ @comment.around
^^^^^ @comment.inside
.set size, 4
^^^^^^^^^^^^ @definition.constant
     ^^^^ @name
     ^^^^ @parameter.around
     ^^^^ @parameter.inside
           ^ @parameter.around
           ^ @parameter.inside
.macro save from
^^^^^^^^^^^^^^^^ @definition.macro
       ^^^^ @name
       ^^^^^^^^^ @parameter.around
       ^^^^^^^^^ @parameter.inside
    push \from
         ^^^^^ @parameter.around
         ^^^^^ @parameter.inside
.endm
main:
^^^^ @name
^^^^^ @definition.function
    mov (%rax), %rbx
        ^^^^^^ @parameter.around
        ^^^^^^ @parameter.inside
                ^^^^ @parameter.around
                ^^^^ @parameter.inside
#define ADD(a) add a, a
^^^^^^^^^^^^^^^^^^^^^^^ @definition.macro
        ^^^ @name
                   ^ @parameter.around
                   ^ @parameter.inside
                      ^ @parameter.around
                      ^ @parameter.inside
