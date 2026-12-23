// a
^^^^ @comment.around
^^^^ @comment.inside
resource b 'c' = {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
         ^ @name
                 ^ @class.inside +2
                 ^ @fold +2
  d: [1, 2]
  ^^^^^^^^^ @entry.around
     ^^^^^^ @entry.inside
      ^ @entry.around
      ^ @entry.inside
         ^ @entry.around
         ^ @entry.inside
}
func e(f string) string => g(f, 1)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
     ^ @name
       ^^^^^^^^ @parameter.around
       ^^^^^^^^ @parameter.inside
                           ^^^^^^^ @function.inside
                             ^ @parameter.inside
                             ^^ @parameter.around
                                ^ @parameter.around
                                ^ @parameter.inside
