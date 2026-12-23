# a
^^^ @comment.around
^^^ @comment.inside
def b(c, d):
^ @definition.function +1
^ @fold +1
^ @function.around +1
    ^ @name
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
    e(c, [1, 2])
    ^^^^^^^^^^^^ @function.inside
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^^ @parameter.around
         ^^^^^^ @parameter.inside
          ^ @entry.around
             ^ @entry.around
