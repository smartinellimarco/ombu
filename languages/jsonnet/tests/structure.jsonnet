// a
^^^^ @comment.around
^^^^ @comment.inside
local b(c, d) = c + d;
      ^ @name
      ^^^^^^^^^^^^^^^ @definition.function
      ^^^^^^^^^^^^^^^ @function.around
        ^ @parameter.inside
        ^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
                ^^^^^ @function.inside
{
^ @fold +3
  e: [1, 2],
  ^^^^^^^^^ @entry.around
     ^^^^^^ @entry.inside
      ^ @entry.inside
      ^^ @entry.around
         ^ @entry.around
         ^ @entry.inside
  f(g):: b(g, 1),
  ^ @name
  ^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^ @entry.around
  ^^^^^^^^^^^^^^ @function.around
    ^ @parameter.around
    ^ @parameter.inside
         ^^^^^^^ @entry.inside
         ^^^^^^^ @function.inside
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
}
