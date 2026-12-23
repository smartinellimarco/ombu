// a
^^^^ @comment.around
^^^^ @comment.inside
#B: {
^ @definition.type +2
^ @entry.around +2
^^ @name
    ^ @entry.inside +2
    ^ @fold +2
	c: [1, 2]
 ^^^^^^^^^ @entry.around
    ^^^^^^ @entry.inside
     ^ @entry.inside
     ^^ @entry.around
        ^ @entry.around
        ^ @entry.inside
}
