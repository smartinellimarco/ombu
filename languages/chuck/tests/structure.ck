// a
^^^^ @comment.around
^^^^ @comment.inside
class B {
^ @class.around +2
^ @definition.class +2
^ @fold +2
      ^ @name
        ^ @fold +2
  fun void c(int d, int e) { f(d, 1); }
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
           ^ @name
                             ^^^^^^^^ @function.inside
                               ^ @parameter.inside
                               ^^ @parameter.around
}
[1, 2] @=> int g[];
 ^ @entry.inside
 ^^ @entry.around
    ^ @entry.around
    ^ @entry.inside
