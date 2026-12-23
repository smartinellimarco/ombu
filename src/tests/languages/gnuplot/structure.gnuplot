# a
^^^ @comment.around
^^^ @comment.inside
f(b, c) = b + c
^ @name
^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^ @function.around
  ^ @parameter.inside
  ^^ @parameter.around
     ^ @parameter.around
     ^ @parameter.inside
          ^^^^^ @function.inside
do for [i=1:2] {
^ @fold +2
  plot f(i, 1)
         ^ @parameter.inside
         ^^ @parameter.around
            ^ @parameter.around
            ^ @parameter.inside
}
