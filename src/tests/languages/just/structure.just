# a
^^^ @comment.around
^^^ @comment.inside
b := "c"
^ @name
^^^^^^^^ @definition.constant
^^^^^^^^ @entry.around
     ^^^ @entry.inside
d e f: g
^ @name
^ @definition.function +1
^ @fold +1
^ @function.around +1
  ^ @parameter.around
  ^ @parameter.inside
    ^ @parameter.around
    ^ @parameter.inside
    h
^^^^^ @function.inside
