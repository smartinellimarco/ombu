# a
^^^ @comment.around
^^^ @comment.inside
fn b {|c d|
^ @definition.function +2
^ @fold +2
^ @function.around +2
   ^ @name
     ^ @fold +2
     ^ @function.around +2
       ^ @parameter.around
       ^ @parameter.inside
         ^ @parameter.around
         ^ @parameter.inside
  e [f g]
  ^^^^^^^ @function.inside
     ^ @entry.around
     ^ @entry.inside
       ^ @entry.around
       ^ @entry.inside
}
var h = [&i=j]
^^^^^^^^^^^^^^ @definition.variable
    ^ @name
         ^^^^ @entry.around
            ^ @entry.inside
