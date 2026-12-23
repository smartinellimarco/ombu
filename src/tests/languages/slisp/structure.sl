; a
^^^ @comment.around
^^^ @comment.inside
(def b (c d) "e"
^ @definition.function +1
^ @fold +1
^ @function.around +1
     ^ @name
        ^ @parameter.around
        ^ @parameter.inside
          ^ @parameter.around
          ^ @parameter.inside
             ^ @function.inside +1
  (f c))
(val g 1)
^^^^^^^^^ @definition.constant
     ^ @name
