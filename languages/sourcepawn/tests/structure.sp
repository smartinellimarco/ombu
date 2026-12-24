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
         ^ @class.inside
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside
methodmap G {
^ @class.around +2
^ @definition.class +2
          ^ @name
            ^ @fold +2
  public void H(int i, int j) { k(i, j); }
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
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
class I {
^ @class.around +3
^ @definition.class +3
      ^ @name
        ^ @fold +3
  I() {}
  ^ @name
  ^ @class.inside +1
  ^^^^^^ @definition.constructor
  ^^^^^^ @definition.method
  ^^^^^^ @function.around
  property int J { get() { return 1; } }
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.property
               ^ @name
                   ^^^^^^^^^^^^^^^^^^^ @function.around
                           ^^^^^^^^^ @function.inside
}
#define K(%1) %1
^^^^^^^^^^^^^^^^ @definition.constant
^^^^^^^^^^^^^^^^ @definition.macro
        ^ @name
public void L() {
^ @definition.function +2
^ @function.around +2
            ^ @name
                ^ @fold +2
  int m[2] = {1, 2};
  ^^^^^^^^^^^^^^^^^^ @function.inside
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside
}
typedef N = () -> int;
^^^^^^^^^^^^^^^^^^^^^^ @definition.type
        ^ @name
new O;
^^^^^^ @definition.constant
    ^ @name
