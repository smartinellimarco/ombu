// a
^^^^ @comment.around
^^^^ @comment.inside
struct B { c: int }
^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^ @definition.struct
       ^ @name
         ^^^^^^^^^^ @class.inside
           ^^^^^^ @entry.around
fun d(e: int, f: int) { g(e, f) }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
    ^ @name
      ^^^^^^ @parameter.inside
      ^^^^^^^ @parameter.around
              ^^^^^^ @parameter.around
              ^^^^^^ @parameter.inside
                      ^^^^^^^^^^^ @function.inside
                          ^ @parameter.inside
                          ^^ @parameter.around
                             ^ @parameter.around
                             ^ @parameter.inside
