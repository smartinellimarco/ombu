#include <stdio.h>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^ @string.special.path
#include "a.h"
^^^^^^^^ @keyword.control.import
         ^^^^^ @string.special.path
#define MAX 10
^^^^^^^ @keyword.directive
        ^^^ @constant
#define SUM(a, b) ((a) + (b))
^^^^^^^ @keyword.directive
        ^^^ @function.macro
            ^ @variable.parameter
                    ^ @variable
                       ^ @operator
#ifdef MAX
       ^^^ @constant
#if defined(A)
    ^^^^^^^ @keyword.directive
            ^ @constant
#endif
#undef MAX
       ^^^ @constant
#endif
/// one
^^^^^^^ @comment.line.documentation
// two
^^^^^^ @comment.line
/** three */
^^^^^^^^^^^^ @comment.block.documentation
/* four */
^^^^^^^^^^ @comment.block
typedef struct point {
^^^^^^^ @keyword.storage.type
        ^^^^^^ @keyword.storage.type
               ^^^^^ @type
  unsigned int x : 3;
  ^^^^^^^^ @type.builtin
           ^^^ @type.builtin
               ^ @variable.other.member
                 ^ @punctuation.delimiter
                   ^ @constant.numeric.integer
  float *y;
  ^^^^^ @type.builtin
         ^ @variable.other.member
  int (*cb)(void);
       ^ @operator
        ^^ @variable.other.member
} point_t;
  ^^^^^^^ @type
enum color { Red, GREEN = 0x1F };
^^^^ @keyword.storage.type
             ^^^ @type.enum.variant
                  ^^^^^ @type.enum.variant
                          ^^^^ @constant.numeric.integer
static const char *names[] = { "a\n" };
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.modifier
             ^^^^ @type.builtin
                   ^^^^^ @variable
                               ^^ @string
                                 ^^ @constant.character.escape
[[nodiscard]] extern int late(int n);
  ^^^^^^^^^ @attribute
              ^^^^^^ @keyword.storage.modifier
                         ^^^^ @function
                                  ^ @variable.parameter
int main(int argc, char **argv, void (*done)(int), int m[argc]) {
    ^^^^ @function
             ^^^^ @variable.parameter
                        ^ @operator
                          ^^^^ @variable.parameter
                                       ^^^^ @variable.parameter
                                                       ^ @variable.parameter
                                                         ^^^^ @variable.parameter
  enum color c = Red;
  ^^^^ @keyword.storage.type
                 ^^^ @type.enum.variant
  size_t n = sizeof(point_t), late2 = 1.5f;
  ^^^^^^ @type.builtin
             ^^^^^^ @keyword.operator
                    ^^^^^^^ @type
                              ^^^^^ @variable
                                      ^^^^ @constant.numeric.float
  argc += n ->x; late(argc); p->cb(late);
  ^^^^ @variable.parameter
       ^^ @operator
          ^ @variable
            ^^ @punctuation.delimiter
              ^ @variable.other.member
                 ^^^^ @function
                      ^^^^ @variable.parameter
                             ^ @variable
                                ^^ @function.method
                                   ^^^^ @function
  for (int i = 0; i < MAX; i++) continue;
  ^^^ @keyword.control.repeat
               ^ @constant.numeric.integer
                    ^ @operator
                      ^^^ @constant
                           ^ @variable
                                ^^^^^^^^ @keyword.control.repeat
  if (!argv) goto end; else return NULL;
  ^^ @keyword.control.conditional
       ^^^^ @variable.parameter
             ^^^^ @keyword.control
                  ^^^ @label
                       ^^^^ @keyword.control.conditional
                            ^^^^^^ @keyword.control.return
                                   ^^^^ @constant.builtin
  switch (c) { case GREEN: break; default: ; }
  ^^^^^^ @keyword.control.conditional
               ^^^^ @keyword.control.conditional
                    ^^^^^ @type.enum.variant
                           ^^^^^ @keyword.control.repeat
                                  ^^^^^^^ @keyword.control.conditional
  char k = 'a', l = '\0', b = true ? 1 : 2;
           ^^^ @constant.character
                    ^ @constant.character
                     ^^ @constant.character.escape
                          ^ @variable
                              ^^^^ @constant.builtin.boolean
                                   ^ @operator
                                       ^ @operator
  __builtin_expect(__FILE__, stderr);
  ^^^^^^^^^^^^^^^^ @function.builtin
                   ^^^^^^^^ @constant.builtin
                             ^^^^^^ @constant.builtin
end:
^^^ @label
  asm("nop");
  ^^^ @keyword
}
void f(int a) { int argc = a; g(argc, main); }
           ^ @variable.parameter
                    ^^^^ @variable
                           ^ @variable.parameter
                                ^^^^ @variable
                                      ^^^^ @function
__attribute__((packed, aligned(4))) int z;
^^^^^^^^^^^^^ @attribute
               ^^^^^^ @attribute
                       ^^^^^^^ @attribute
