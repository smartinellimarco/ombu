program a
^ @definition.module +27
        ^ @name

option +r;
^ @fold +1
option -c;

#include "b.h"
^ @fold +1
#include "c.h"
#define D 1
^ @definition.constant +1
        ^ @name

// One
^ @comment.around +1
^ @fold +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
struct e {
^ @class.around +2
^ @definition.struct +2
       ^ @name
         ^ @class.inside +2
         ^ @fold +2
    int f;
};

int g[2] = {1, 2};
            ^ @entry.inside
            ^^ @entry.around
               ^ @entry.around
               ^ @entry.inside

ss h {
^ @class.around +6
^ @definition.class +6
^ @fold +6
   ^ @name
    state i {
    ^ @class.around +4
    ^ @definition.function +4
    ^ @fold +4
          ^ @name
            ^ @class.inside +4
        when (j(g, 2)) {
        ^ @function.around +2
                ^ @parameter.inside
                ^^ @parameter.around
                   ^ @parameter.around
                   ^ @parameter.inside
                       ^ @fold +2
                       ^ @function.inside +2
            j(1);
              ^ @parameter.around
              ^ @parameter.inside
        } state i
    }
}

int k(int l, int m) {
^ @definition.function +2
^ @function.around +2
    ^ @name
      ^^^^^ @parameter.inside
      ^^^^^^ @parameter.around
             ^^^^^ @parameter.around
             ^^^^^ @parameter.inside
                    ^ @fold +2
                    ^ @function.inside +2
    return l;
}
