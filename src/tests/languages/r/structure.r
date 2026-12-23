# a
^ @definition.variable +5
^^^ @comment.around
^^^ @comment.inside
b <- function(c, d = 1) {
^ @name
^ @definition.function +2
     ^ @function.around +2
              ^ @parameter.inside
              ^^ @parameter.around
               ^ @parameter.around
               ^ @parameter.inside
                 ^^^^^ @parameter.around
                 ^^^^^ @parameter.inside
                        ^ @fold +2
                        ^ @function.inside +2
  e(c, d)
    ^ @parameter.inside
    ^^ @parameter.around
     ^ @parameter.around
     ^ @parameter.inside
       ^ @parameter.around
       ^ @parameter.inside
}

f <- 1
^ @name
