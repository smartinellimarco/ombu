// a
^^^^ @comment.around
^^^^ @comment.inside
enum B { C, D }
^^^^^^^^^^^^^^^ @definition.enum
     ^ @name
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside
machine E {
^ @class.around +4
^ @definition.class +4
        ^ @name
          ^ @fold +4
  start state F {
  ^ @class.around +2
  ^ @class.inside +2
  ^ @definition.method +2
  ^ @fold +2
              ^ @name
    entry { g(1, 2); }
    ^^^^^^^^^^^^^^^^^^ @class.inside
    ^^^^^^^^^^^^^^^^^^ @function.around
            ^^^^^^^^ @function.inside
              ^ @parameter.inside
              ^^ @parameter.around
                 ^ @parameter.around
                 ^ @parameter.inside
  }
}
fun h(i: int, j: int) { k = 1; }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
    ^ @name
      ^^^^^^ @parameter.inside
      ^^^^^^^ @parameter.around
              ^^^^^^ @parameter.around
              ^^^^^^ @parameter.inside
                        ^^^^^^ @function.inside
