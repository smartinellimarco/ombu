#define NAME(x) counter_##x##_t counter_##x = 0x##x
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^^^^^^^^^^^^ @type
                                ^^^^^^^^^^^ @variable
                                            ^ @operator
                                              ^^^^^ @constant.numeric.integer
#define TEXT(x) show(#x, "is " #x, # x)
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^ @function
                     ^^ @string
                         ^^^^^ @string
                               ^^ @string
                                   ^^^ @string
#define LAST(x) free(x); x = NULL
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^ @function
                     ^ @variable
                         ^ @variable
                           ^ @operator
                             ^^^^ @constant.builtin
#define LOOP(i, n) for (int i = 0; i < n; i++)
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^ @variable.parameter
                   ^^^ @keyword.control.repeat
                        ^^^ @type.builtin
                            ^ @variable
                              ^ @operator
                                ^ @constant.numeric.integer
                                   ^ @variable
                                     ^ @operator
                                       ^ @variable
                                          ^ @variable
                                           ^^ @operator
#define ONCE(x) do { run(x); } while (0)
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^ @keyword.control.repeat
                     ^^^ @function
                         ^ @variable
                               ^^^^^ @keyword.control.repeat
                                      ^ @constant.numeric.integer
#define OPEN(x) if (x) {
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^ @keyword.control.conditional
                    ^ @variable
#define CLOSE } while (0)
^^^^^^^ @keyword.directive
        ^^^^^ @constant
                ^^^^^ @keyword.control.repeat
                       ^ @constant.numeric.integer
#define FIELDS(x) .name = #x, .size = sizeof(x)
^^^^^^^ @keyword.directive
        ^^^^^^ @function.macro
               ^ @variable.parameter
                   ^^^^ @variable.other.member
                        ^ @operator
                          ^^ @string
                               ^^^^ @variable.other.member
                                    ^ @operator
                                      ^^^^^^ @keyword.operator
                                             ^ @variable
#define VALUES { 1, 2 }
^^^^^^^ @keyword.directive
        ^^^^^^ @constant
                 ^ @constant.numeric.integer
                    ^ @constant.numeric.integer
#define PARAMS int first, char *second
^^^^^^^ @keyword.directive
        ^^^^^^ @constant
               ^^^ @type.builtin
                   ^^^^^ @variable.parameter
                          ^^^^ @type.builtin
                               ^ @operator
                                ^^^^^^ @variable.parameter
#define KIND struct list *
^^^^^^^ @keyword.directive
        ^^^^ @constant
             ^^^^^^ @keyword.storage.type
                    ^^^^ @type
                         ^ @operator
#define CAST (struct list *)
^^^^^^^ @keyword.directive
        ^^^^ @constant
              ^^^^^^ @keyword.storage.type
                     ^^^^ @type
                          ^ @operator
#define TAIL(x) , x##_last
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                  ^^^^^^^^ @type
#define LESS <
^^^^^^^ @keyword.directive
        ^^^^ @constant
             ^ @operator
#define FAST static inline
^^^^^^^ @keyword.directive
        ^^^^ @constant
             ^^^^^^ @keyword.storage.modifier
                    ^^^^^^ @keyword.storage.modifier
#define CASE(x) case KIND_##x: return #x
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^ @keyword.control.conditional
                     ^^^^^^^^ @variable
                               ^^^^^^ @keyword.control.return
                                      ^^ @string
#define VALUE(x) ({ int y = (x); y + 1; })
^^^^^^^ @keyword.directive
        ^^^^^ @function.macro
              ^ @variable.parameter
                    ^^^ @type.builtin
                        ^ @variable
                          ^ @operator
                             ^ @variable
                                 ^ @variable
                                   ^ @operator
                                     ^ @constant.numeric.integer
#define MAKE(x) \
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
  static int make_##x(void) \
  ^^^^^^ @keyword.storage.modifier
         ^^^ @type.builtin
             ^^^^^^^^ @function
                      ^^^^ @type.builtin
  { \
    return x; \
    ^^^^^^ @keyword.control.return
           ^ @variable
  }
#define TRAIL int a; \
^^^^^^^ @keyword.directive
        ^^^^^ @constant
              ^^^ @type.builtin
                  ^ @variable

static PATH(first, "a")
^^^^^^ @keyword.storage.modifier
       ^^^^ @function
            ^^^^^ @variable
                   ^^^ @string
PATH(second, "b")
^^^^ @function
     ^^^^^^ @variable
             ^^^ @string
static PATH(third, "c")
^^^^^^ @keyword.storage.modifier
       ^^^^ @function
            ^^^^^ @variable
                   ^^^ @string
