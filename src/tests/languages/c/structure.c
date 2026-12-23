#include <a.h>
^ @fold +1
#include <b.h>

// one
^ @comment.around +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
#define N 1
^^^^^^^^^^^ @definition.constant
        ^ @name
#define M(a) a
^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^ @function.around
        ^ @name
             ^ @function.inside

struct s {
^ @class.around +3
^ @definition.struct +3
^ @fold +3
       ^ @name
         ^ @class.inside +3
  int a;
  int b;
};

typedef enum e {
^ @definition.type +3
        ^ @class.around +3
        ^ @definition.enum +3
        ^ @fold +3
             ^ @name
               ^ @class.inside +3
  A,
  ^ @entry.around
  B = 2,
  ^^^^^ @entry.around
      ^ @entry.inside
} e_t;
  ^^^ @name

union u {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
      ^ @name
        ^ @class.inside +2
  int a;
};

int f(int a, int b) {
^ @fold +8
^ @function.around +8
    ^ @name
    ^^^^^^^^^^^^^^^ @definition.function
      ^^^^^ @parameter.inside
      ^^^^^^ @parameter.around
             ^^^^^ @parameter.around
             ^^^^^ @parameter.inside
                    ^ @function.inside +8
  if (a) {
  ^ @fold +2
    g(a, b);
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
  }

  int x[] = { 1, 2 };
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside

  return a;
}
