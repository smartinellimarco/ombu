// a
^^^^ @comment.around
^^^^ @comment.inside
contract A {
^ @class.around +5
^ @definition.class +5
         ^ @name
           ^ @class.inside +5
           ^ @fold +5
    b: Int = 1;
    ^ @name
    ^^^^^^^^^^ @definition.field
    fun c(d: Int, e: Int) {
    ^ @definition.method +2
    ^ @function.around +2
        ^ @name
          ^^^^^^ @parameter.inside
          ^^^^^^^ @parameter.around
                  ^^^^^^ @parameter.around
                  ^^^^^^ @parameter.inside
                          ^ @fold +2
                          ^ @function.inside +2
        f(d, S{ g: 1, h: 2 });
          ^ @parameter.inside
          ^^ @parameter.around
             ^^^^^^^^^^^^^^^ @parameter.around
             ^^^^^^^^^^^^^^^ @parameter.inside
                ^^^^^ @entry.around
                   ^ @entry.inside
                      ^^^^ @entry.around
                         ^ @entry.inside
    }
}
struct S { g: Int; h: Int; }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.struct
       ^ @name
         ^^^^^^^^^^^^^^^^^^^ @class.inside
           ^ @name
           ^^^^^^ @definition.field
           ^^^^^^ @entry.around
              ^^^ @entry.inside
                   ^ @name
                   ^^^^^^ @definition.field
                   ^^^^^^ @entry.around
                      ^^^ @entry.inside
const I: Int = 1;
^^^^^^^^^^^^^^^^^ @definition.constant
      ^ @name
