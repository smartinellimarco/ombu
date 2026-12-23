#include <a>
^ @fold +1
#include <b>
// c
^^^^ @comment.around
^^^^ @comment.inside
enum D { E, F }
^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^ @definition.type
     ^ @name
       ^^^^^^^^ @class.inside
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside
methodmap G {
^ @class.around +2
^ @definition.class +2
^ @fold +2
          ^ @name
  public void H(int i, int j) { k(i, j); }
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
              ^ @name
                ^^^^^ @parameter.inside
                ^^^^^^ @parameter.around
                       ^^^^^ @parameter.around
                       ^^^^^ @parameter.inside
                              ^^^^^^^^^^^^ @function.inside
                                  ^ @parameter.inside
                                  ^^ @parameter.around
                                     ^ @parameter.around
                                     ^ @parameter.inside
}
public void L() {
^ @definition.function +2
^ @function.around +2
            ^ @name
                ^ @fold +2
                ^ @function.inside +2
  int m[2] = {1, 2};
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside
}
