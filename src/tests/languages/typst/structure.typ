= A
^ @class.around +5
^ @definition.section +5
^ @fold +5
  ^ @name
   ^ @class.inside +5
// b
^^^^ @comment.around
^^^^ @comment.inside
#let c(d, e) = d
 ^^^^^^^^^^^^^^^ @definition.function
 ^^^^^^^^^^^^^^^ @function.around
     ^ @name
       ^ @parameter.inside
       ^^ @parameter.around
          ^ @parameter.around
          ^ @parameter.inside
               ^ @function.inside
#f(1, g: 2)
   ^ @parameter.inside
   ^^ @parameter.around
      ^^^^ @entry.around
      ^^^^ @parameter.around
      ^^^^ @parameter.inside
         ^ @entry.inside
== H
^ @class.around +1
^ @definition.section +1
^ @fold +1
   ^ @name
    ^ @class.inside +1
i
