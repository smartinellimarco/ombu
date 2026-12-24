// a
^^^^ @comment.around
^^^^ @comment.inside
Foo : Bar {
^ @class.around +2
^ @definition.class +2
^ @fold +2
^^^ @name
	b { |c, d| ^[1, 2] }
 ^ @name
 ^^^^^^^^^^^^^^^^^^^^ @class.inside
 ^^^^^^^^^^^^^^^^^^^^ @definition.method
 ^^^^^^^^^^^^^^^^^^^^ @function.around
     ^^^^^^^^^^^^^^ @function.inside
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside
}
+ E {
^ @class.around +2
^ @definition.class +2
^ @fold +2
  ^ @name
	== { |f| g }
 ^^ @name
 ^^^^^^^^^^^^ @class.inside
 ^^^^^^^^^^^^ @definition.method
 ^^^^^^^^^^^^ @function.around
      ^^^^^ @function.inside
       ^ @parameter.around
       ^ @parameter.inside
}
h(1, (i: 2))
  ^ @parameter.inside
  ^^ @parameter.around
     ^^^^^^ @parameter.around
     ^^^^^^ @parameter.inside
      ^^^^ @entry.around
      ^^^^ @entry.inside
