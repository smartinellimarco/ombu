# a
^^^ @comment.around
^^^ @comment.inside
type
^ @fold +2
  B = object
  ^ @name
  ^ @class.around +1
  ^ @definition.type +1
      ^ @class.inside +1
      ^ @fold +1
    c: int
    ^^^^^^ @entry.around
    ^^^^^^ @entry.inside
proc d(e: int, f: int) =
^ @definition.function +1
^ @fold +1
^ @function.around +1
     ^ @name
       ^^^^^^ @parameter.inside
       ^^^^^^^ @parameter.around
               ^^^^^^ @parameter.around
               ^^^^^^ @parameter.inside
                        ^ @function.inside +1
  g(e, f)
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
test "h":
^ @fold +1
^ @test.around +1
     ^^^ @parameter.around
     ^^^ @parameter.inside
         ^ @parameter.around +1
         ^ @parameter.inside +1
         ^ @test.inside +1
  i()
