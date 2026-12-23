# a
^^^ @comment.around
^^^ @comment.inside
def b [c: int, d] {
^ @definition.function +2
^ @function.around +2
    ^ @name
       ^^^^^^^ @parameter.around
       ^^^^^^^ @parameter.inside
               ^ @parameter.around
               ^ @parameter.inside
                  ^ @fold +2
                  ^ @function.inside +2
  { e: 1 }
    ^^^^ @entry.around
       ^ @entry.inside
}
