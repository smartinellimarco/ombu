// a
^^^^ @comment.around
^^^^ @comment.inside
class B
^ @class.around +3
^ @definition.class +3
^ @fold +3
      ^ @name
  let c: D = 1
  ^ @class.inside +2
  ^^^^^^^^^^^^ @definition.field
  ^^^^^^^^^^^^ @entry.around
  ^^^^^^^^^^^^ @entry.inside
      ^ @name
  fun e(f: G, h: I) =>
  ^ @definition.method +1
  ^ @fold +1
  ^ @function.around +1
      ^ @name
        ^^^^ @parameter.inside
        ^^^^^ @parameter.around
              ^^^^ @parameter.around
              ^^^^ @parameter.inside
    j(f, [1; 2])
    ^^^^^^^^^^^^ @function.inside
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^^ @parameter.around
         ^^^^^^ @parameter.inside
          ^^^^ @entry.around
          ^^^^ @entry.inside
