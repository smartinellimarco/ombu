# a
^^^ @comment.around
^^^ @comment.inside
let b = fun c d => c d in
    ^ @name
    ^^^^^^^^^^^^^^^^^^ @definition.constant
    ^^^^^^^^^^^^^^^^^^ @definition.function
        ^^^^^^^^^^^^^^ @function.around
            ^ @parameter.around
            ^ @parameter.inside
                   ^^^ @function.inside
{
^ @class.around +3
^ @class.inside +3
^ @fold +3
  e = fun f => f 1,
  ^ @name
  ^^^^^^^^^^^^^^^^ @definition.field
  ^^^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^^^ @entry.around
      ^^^^^^^^^^^^ @entry.inside
      ^^^^^^^^^^^^ @function.around
          ^ @parameter.around
          ^ @parameter.inside
               ^^^ @function.inside
  g = [1, 2],
  ^ @name
  ^^^^^^^^^^ @definition.field
  ^^^^^^^^^^ @entry.around
      ^^^^^^ @entry.inside
       ^ @entry.inside
       ^^ @entry.around
          ^ @entry.around
          ^ @entry.inside
}
