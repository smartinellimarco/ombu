// a
^^^^ @comment.around
^^^^ @comment.inside
fun b(c : int, d : int)
^ @definition.function +2
^ @function.around +2
    ^ @name
      ^^^^^^^ @parameter.inside
      ^^^^^^^^ @parameter.around
               ^^^^^^^ @parameter.around
               ^^^^^^^ @parameter.inside
                       ^ @fold +2
                       ^ @function.inside +2
  e(c, d)
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside

type f
^ @class.around +3
^ @definition.type +3
     ^ @name
      ^ @class.inside +3
      ^ @fold +3
  G
  ^ @definition.constant
  ^ @entry.around
  ^ @entry.inside
  ^ @name
  ^ @fold +2
  H(i : int)
  ^ @name
  ^^^^^^^^^^ @definition.constant
  ^^^^^^^^^^ @entry.around
  ^^^^^^^^^^ @entry.inside
    ^^^^^^^ @parameter.around
    ^^^^^^^ @parameter.inside

val j = 1
^^^^^^^^^ @definition.constant
    ^ @name
