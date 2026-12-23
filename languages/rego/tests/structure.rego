package a
# b
^^^ @comment.around
^^^ @comment.inside
c(d) := e {
^ @name
^ @definition.function +3
^ @fold +3
^ @function.around +3
  ^ @parameter.around
  ^ @parameter.inside
          ^ @fold +3
    f(d, [1, 2])
    ^ @function.inside +1
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^^ @parameter.around
         ^^^^^^ @parameter.inside
          ^ @entry.inside
          ^^ @entry.around
             ^ @entry.around
             ^ @entry.inside
    e := {"g": 1}
          ^^^^^^ @entry.around
               ^ @entry.inside
}
