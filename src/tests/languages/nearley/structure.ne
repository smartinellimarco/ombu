# a
^^^ @comment.around
^^^ @comment.inside
b -> c d
^ @name
^^^^^^^^ @definition.function
^^^^^^^^ @function.around
     ^^^ @entry.around
     ^^^ @entry.inside
     ^^^ @function.inside
  | e
f[X] -> ($X)
^ @name
^^^^^^^^^^^^ @definition.macro
^^^^^^^^^^^^ @function.around
        ^^^^ @entry.around
        ^^^^ @entry.inside
        ^^^^ @function.inside
         ^^ @entry.around
         ^^ @entry.inside
