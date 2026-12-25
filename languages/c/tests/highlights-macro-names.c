struct ENTRY(a, b) first;
^^^^^^ @keyword.storage.type
       ^^^^^ @function.macro
             ^ @variable
                ^ @variable
                   ^^^^^ @variable
#define LAST(a) typedef struct ENTRY(a, 0)
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^^^^ @keyword.storage.type
                        ^^^^^^ @keyword.storage.type
                               ^^^^^ @function.macro
                                     ^ @variable
                                        ^ @constant.numeric.integer
#define TYPE(a) typedef relptr(a) name
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^^^^ @keyword.storage.type
                        ^^^^^^ @function.macro
                               ^ @variable
                                  ^^^^ @type
struct one { __fields };
^^^^^^ @keyword.storage.type
       ^^^ @type
             ^^^^^^^^ @variable
struct two { three (*four)[2]; struct five (*six)(int); };
^^^^^^ @keyword.storage.type
       ^^^ @type
             ^^^^^ @type
                    ^ @operator
                     ^^^^ @variable.other.member
                           ^ @constant.numeric.integer
                               ^^^^^^ @keyword.storage.type
                                      ^^^^ @type
                                            ^ @operator
                                             ^^^ @variable.other.member
                                                  ^^^ @type.builtin
int a, __attribute__((unused)) b;
^^^ @type.builtin
    ^ @variable
       ^^^^^^^^^^^^^ @attribute
                      ^^^^^^ @attribute
                               ^ @variable
struct seven c = { .d = GET_OR(e, {0}), };
^^^^^^ @keyword.storage.type
       ^^^^^ @type
             ^ @variable
               ^ @operator
                    ^ @variable.other.member
                      ^ @operator
                        ^^^^^^ @function
                               ^ @variable
                                   ^ @constant.numeric.integer
void f(void)
^^^^ @type.builtin
     ^ @function
       ^^^^ @type.builtin
{
  LOOPBYTE(size)
  ^^^^^^^^ @function.macro
           ^^^^ @variable
    g[i] |= h[i];
    ^ @variable
      ^ @variable
         ^^ @operator
            ^ @variable
              ^ @variable
  asm(LABEL(x));
  ^^^ @keyword
      ^^^^^ @function
            ^ @variable
}
