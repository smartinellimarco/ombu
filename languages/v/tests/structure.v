// a
^^^^ @comment.around
^^^^ @comment.inside
fn b(c int, d int) {
^ @definition.function +2
^ @function.around +2
   ^ @name
     ^^^^^ @parameter.inside
     ^^^^^^ @parameter.around
            ^^^^^ @parameter.around
            ^^^^^ @parameter.inside
                   ^ @fold +2
                   ^ @function.inside +2
	e(c, [1, 2])
   ^ @parameter.inside
   ^^ @parameter.around
      ^^^^^^ @parameter.around
      ^^^^^^ @parameter.inside
       ^ @entry.inside
       ^^ @entry.around
          ^ @entry.around
          ^ @entry.inside
}

struct F {
^ @class.around +2
^ @definition.struct +2
       ^ @name
         ^ @class.inside +2
         ^ @fold +2
	g int
 ^^^^^ @entry.around
 ^^^^^ @entry.inside
}
