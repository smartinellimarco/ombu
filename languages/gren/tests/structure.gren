module A exposing (b)
^^^^^^^^^^^^^^^^^^^^^ @definition.module
       ^ @name

-- a
^^^^ @comment.around
^^^^ @comment.inside
type C = D | E Int
^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^ @definition.type
     ^ @name
         ^ @definition.constant
         ^ @entry.around
         ^ @entry.inside
         ^ @name
             ^ @name
             ^^^^^ @definition.constant
             ^^^^^ @entry.around
             ^^^^^ @entry.inside

b : Int -> Int
b c d =
^ @name
^ @definition.function +1
^ @fold +1
^ @function.around +1
  ^ @parameter.around
  ^ @parameter.inside
    e c [ 1, 2 ]
    ^^^^^^^^^^^^ @function.inside
      ^ @parameter.around
      ^ @parameter.inside
          ^ @entry.inside
          ^^ @entry.around
             ^ @entry.around
             ^ @entry.inside
