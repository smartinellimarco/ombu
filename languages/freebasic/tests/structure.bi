' a
^^^ @comment.around
^^^ @comment.inside
SUB B(c AS LONG, d AS LONG)
^ @definition.function +2
^ @fold +2
^ @function.around +2
    ^ @name
      ^^^^^^^^^ @parameter.inside
      ^^^^^^^^^^ @parameter.around
                 ^^^^^^^^^ @parameter.around
                 ^^^^^^^^^ @parameter.inside
    E(c, 1)
    ^^^^^^^ @function.inside
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
END SUB
