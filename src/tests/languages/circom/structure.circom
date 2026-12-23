include "a";
^ @fold +1
include "b";
// c
^^^^ @comment.around
^^^^ @comment.inside
template D(e, f) {
^ @class.around +2
^ @definition.class +2
         ^ @name
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
                 ^ @class.inside +2
                 ^ @fold +2
    g <== h(i, [1, 2]);
            ^ @parameter.inside
            ^^ @parameter.around
               ^^^^^^ @parameter.around
               ^^^^^^ @parameter.inside
                ^ @entry.inside
                ^^ @entry.around
                   ^ @entry.around
                   ^ @entry.inside
}
