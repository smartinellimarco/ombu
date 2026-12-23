; a
^^^ @comment.around
^^^ @comment.inside
define i32 @b(i32 %c, i32 %d) {
^ @definition.function +2
^ @function.around +2
           ^^ @name
              ^^^^^^ @parameter.inside
              ^^^^^^^ @parameter.around
                      ^^^^^^ @parameter.around
                      ^^^^^^ @parameter.inside
                              ^ @fold +2
                              ^ @function.inside +2
  ret i32 %c
}
