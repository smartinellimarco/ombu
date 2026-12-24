a+ => %b "c\n\u0041" `d\`i . []e] [^\]]
^^ @function
   ^^ @operator
      ^^ @constant
         ^^ @string
           ^^^^^^^^ @constant.character.escape
                   ^ @string
                     ^^^^ @string
                         ^ @keyword.storage.modifier
                           ^ @variable.builtin
                             ^^^^ @string.regexp
                                  ^^^^^ @string.regexp
  | f?["g" h, null] {% ([i]) => i %} # j
  ^ @operator
    ^^ @function.macro
       ^^^ @string
           ^ @variable
              ^^^^ @constant.builtin
                         ^ @variable.parameter
                             ^^ @operator
                                ^ @variable.parameter
                                     ^^^ @comment.line
@{%
k
^ @variable
%}
@preprocessor typescript
^^^^^^^^^^^^^ @keyword.directive
              ^^^^^^^^^^ @constant
l[M, N] ---> $M ($N | null):?
^ @function.macro
  ^ @variable.parameter
     ^ @variable.parameter
        ^^^^ @operator
             ^^ @variable.parameter
                 ^^ @variable.parameter
                    ^ @operator
                      ^^^^ @constant.builtin
                           ^^ @operator
