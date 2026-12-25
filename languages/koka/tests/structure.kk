// a
^^^^ @comment.around
^^^^ @comment.inside
fun b(c : int, d : int)
^ @definition.function +1
^ @function.around +1
    ^ @name
      ^^^^^^^ @parameter.inside
      ^^^^^^^^ @parameter.around
               ^^^^^^^ @parameter.around
               ^^^^^^^ @parameter.inside
                       ^ @fold +1
                       ^ @function.inside +1
  e(c, d)
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside

type f
^ @class.around +2
^ @definition.type +2
     ^ @name
      ^ @class.inside +2
      ^ @fold +2
  G
  ^ @definition.constant
  ^ @entry.around
  ^ @entry.inside
  ^ @name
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
