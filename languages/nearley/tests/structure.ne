# a
^^^ @comment.around
^^^ @comment.inside
b -> c d
^ @name
^ @definition.function +1
^ @fold +1
^ @function.around +1
     ^ @function.inside +1
     ^^^ @entry.around
     ^^^ @entry.inside
  | e
    ^ @entry.around
    ^ @entry.inside
f[X] -> ($X)
^ @name
^^^^^^^^^^^^ @definition.macro
^^^^^^^^^^^^ @function.around
  ^ @parameter.around
  ^ @parameter.inside
        ^^^^ @entry.around
        ^^^^ @entry.inside
        ^^^^ @function.inside
         ^^ @entry.around
         ^^ @entry.inside
