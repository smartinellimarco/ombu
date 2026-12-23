% a
^^^ @comment.around
^^^ @comment.inside
b(C, d) :- e([C, 1]).
^ @name
^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^ @function.around
  ^ @parameter.inside
  ^^ @parameter.around
     ^ @parameter.around
     ^ @parameter.inside
           ^^^^^^^^^ @function.inside
             ^^^^^^ @parameter.around
             ^^^^^^ @parameter.inside
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside
f(g).
^ @name
^^^^^ @definition.function
^^^^^ @function.around
  ^ @parameter.around
  ^ @parameter.inside
