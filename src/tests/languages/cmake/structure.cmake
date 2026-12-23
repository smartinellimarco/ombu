# a
^^^ @comment.around
^^^ @comment.inside
function(b c)
^ @definition.function +2
^ @fold +2
^ @function.around +2
         ^ @name
         ^ @parameter.around
         ^ @parameter.inside
           ^ @parameter.around
           ^ @parameter.inside
             ^ @function.inside +1
  d(1 2)
    ^ @parameter.around
    ^ @parameter.inside
      ^ @parameter.around
      ^ @parameter.inside
endfunction()

add_library(e f.c)
^^^^^^^^^^^^^^^^^^ @definition.module
            ^ @name
            ^ @parameter.around
            ^ @parameter.inside
              ^^^ @parameter.around
              ^^^ @parameter.inside
