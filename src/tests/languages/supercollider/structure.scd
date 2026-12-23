// a
^^^^ @comment.around
^^^^ @comment.inside
Foo : Bar {
^ @class.around +2
^ @definition.class +2
^ @fold +2
^^^ @name
	b { |c, d| ^[1, 2] }
 ^ @definition.method
 ^ @name
 ^^^^^^^^^^^^^^^^^^^^ @class.inside
   ^^^^^^^^^^^^^^^^^^ @function.around
   ^^^^^^^^^^^^^^^^^^ @function.inside
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside
}
