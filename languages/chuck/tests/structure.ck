// a
^^^^ @comment.around
^^^^ @comment.inside
class B {
^ @class.around +2
^ @definition.class +2
      ^ @name
        ^ @fold +2
  fun void c(int d, int e) { f(d, 1); }
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
           ^ @name
             ^^^^^ @parameter.inside
             ^^^^^^ @parameter.around
                    ^^^^^ @parameter.around
                    ^^^^^ @parameter.inside
                             ^^^^^^^^ @function.inside
                               ^ @parameter.inside
                               ^^ @parameter.around
                                  ^ @parameter.around
                                  ^ @parameter.inside
}
[1, 2] @=> int g[];
 ^ @entry.inside
 ^^ @entry.around
    ^ @entry.around
    ^ @entry.inside
