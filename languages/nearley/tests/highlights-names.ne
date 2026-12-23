# c
^^^ @comment.line
@{% const a = 1; %}
^^^ @punctuation.special
                 ^^ @punctuation.special
@include "b.ne"
^^^^^^^^ @keyword.control.import
         ^^^^^^ @string.special.path
@lexer lexer
^^^^^^ @keyword.directive
       ^^^^^ @constant
main -> expr {% id %} | "a"i:+ [a-z]:* null
^^^^ @function
     ^^ @operator
        ^^^^ @variable
                      ^ @operator
                        ^^^ @string
                           ^ @keyword.storage.modifier
                            ^^ @operator
                               ^^^^^ @string.regexp
                                       ^^^^ @constant.builtin
expr -> number ("+" | %tok) _
               ^ @punctuation.bracket
                      ^^^^ @constant
list[X] -> $X ("," $X):*
^^^^ @function.macro
     ^ @variable.parameter
           ^^ @variable.parameter
