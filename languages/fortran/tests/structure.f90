! a
^^^ @comment.around
^^^ @comment.inside
function b(c, d)
^ @definition.function +2
^ @fold +2
^ @function.around +2
         ^ @name
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
  e = f(c, [1, 2])
        ^ @parameter.inside
        ^^ @parameter.around
           ^^^^^^ @parameter.around
           ^^^^^^ @parameter.inside
            ^ @entry.inside
            ^^ @entry.around
               ^ @entry.around
               ^ @entry.inside
end function b
