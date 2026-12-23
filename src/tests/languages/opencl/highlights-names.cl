// c
^^^^ @comment.line
#define X 1
^^^^^^^ @keyword.directive
        ^ @constant
__kernel void f(__global const float4 *a, read_only image2d_t img, uint n) {
^^^^^^^^ @keyword.storage.modifier
         ^^^^ @type.builtin
              ^ @function
                ^^^^^^^^ @keyword.storage.modifier
                         ^^^^^ @keyword.storage.modifier
                               ^^^^^^ @type.builtin
                                      ^ @operator
                                       ^ @variable.parameter
                                          ^^^^^^^^^ @keyword.storage.modifier
                                                    ^^^^^^^^^ @type.builtin
  size_t i = get_global_id(0);
  ^^^^^^ @type.builtin
             ^^^^^^^^^^^^^ @function
                           ^ @constant.numeric.integer
  a[i].xy = (float2)(1.0f, 'c');
  ^ @variable.parameter
       ^^ @variable.other.member
             ^^^^^^ @type.builtin
                     ^^^^ @constant.numeric.float
                           ^^^ @constant.character
  if (i > 1) { return; } else { goto l; }
  ^^ @keyword.control.conditional
               ^^^^^^ @keyword.control.return
                         ^^^^ @keyword.control.conditional
                                ^^^^ @keyword.control
                                     ^ @label
  for (int j = 0; j < n; j++) continue;
  ^^^ @keyword.control.repeat
                    ^ @operator
                              ^^^^^^^^ @keyword.control.repeat
l:
  while (true) x->y = i ? 1 : 2;
         ^^^^ @constant.builtin.boolean
               ^ @variable
                ^^ @punctuation.delimiter
                        ^ @operator
                            ^ @operator
}
typedef struct { int a; } S;
^^^^^^^ @keyword.storage.type
        ^^^^^^ @keyword.storage.type
                          ^ @type
enum E { A };
     ^ @type
         ^ @type.enum.variant
char *s = "a\n";
            ^^ @constant.character.escape
