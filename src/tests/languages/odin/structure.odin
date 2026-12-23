package a

// b
^^^^ @comment.around
^^^^ @comment.inside
C :: struct {
^ @name
^ @class.around +2
^ @definition.struct +2
^ @fold +2
	d: int,
 ^^^^^^ @entry.around
 ^^^^^^ @entry.inside
}

e :: proc(f, g: int) {
^ @name
^ @definition.function +2
^ @function.around +2
          ^^^^^^^^^ @parameter.around
          ^^^^^^^^^ @parameter.inside
                     ^ @fold +2
                     ^ @function.inside +2
	h(f, 1)
   ^ @parameter.inside
   ^^ @parameter.around
      ^ @parameter.around
      ^ @parameter.inside
}
