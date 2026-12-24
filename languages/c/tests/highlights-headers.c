API(const char *) name_of(const struct item *it);
^^^ @function.macro
    ^^^^^ @keyword.storage.modifier
          ^^^^ @type.builtin
               ^ @operator
                  ^^^^^^^ @function
                          ^^^^^ @keyword.storage.modifier
                                ^^^^^^ @keyword.storage.type
                                       ^^^^ @type
                                            ^ @operator
                                             ^^ @variable.parameter
API(int)
^^^ @function.macro
    ^^^ @type.builtin
count_of(void);
^^^^^^^^ @function
         ^^^^ @type.builtin
typedef void (CALL *callback)(void *data);
^^^^^^^ @keyword.storage.type
        ^^^^ @type.builtin
              ^^^^ @attribute
                   ^ @operator
                    ^^^^^^^^ @type
                              ^^^^ @type.builtin
                                   ^ @operator
                                    ^^^^ @variable.parameter
typedef int __nonnull_args(2, 3) (*compare)(void *);
^^^^^^^ @keyword.storage.type
        ^^^ @type.builtin
            ^^^^^^^^^^^^^^ @attribute
                           ^ @constant.numeric.integer
                              ^ @constant.numeric.integer
                                  ^ @operator
                                   ^^^^^^^ @type
                                            ^^^^ @type.builtin
                                                 ^ @operator
struct item {
^^^^^^ @keyword.storage.type
       ^^^^ @type
  long (CALL *size)(void *data);
  ^^^^ @type.builtin
        ^^^^ @attribute
             ^ @operator
              ^^^^ @variable.other.member
                    ^^^^ @type.builtin
                         ^ @operator
                          ^^^^ @variable.parameter
  DECLARE_ARRAY(char, value) __aligned(8);
  ^^^^^^^^^^^^^ @function
                ^^^^ @type.builtin
                      ^^^^^ @variable
                             ^^^^^^^^^ @attribute
                                       ^ @constant.numeric.integer
  struct_group(flags, u64 a:1; u64 b:2;);
  ^^^^^^^^^^^^ @function
               ^^^^^ @variable
                      ^^^ @type
                          ^ @variable
                            ^ @constant.numeric.integer
                               ^^^ @type
                                   ^ @variable
                                     ^ @constant.numeric.integer
  u32 : 4;
  ^^^ @type
        ^ @constant.numeric.integer
};
static inline PRESERVING(1) PRESERVING(2)
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword.storage.modifier
              ^^^^^^^^^^ @attribute
                         ^ @constant.numeric.integer
                            ^^^^^^^^^^ @function
                                       ^ @constant.numeric.integer
const char *text_of(int a);
^^^^^ @keyword.storage.modifier
      ^^^^ @type.builtin
           ^ @operator
            ^^^^^^^ @function
                    ^^^ @type.builtin
                        ^ @variable.parameter
extern void __error("no") __overflow(void);
^^^^^^ @keyword.storage.modifier
       ^^^^ @type.builtin
            ^^^^^^^ @attribute
                    ^^^^ @string
                          ^^^^^^^^^^ @function
                                     ^^^^ @type.builtin
linkage __printf(1, 2) __cold
^^^^^^^ @attribute
        ^^^^^^^^ @attribute
                 ^ @constant.numeric.integer
                    ^ @constant.numeric.integer
                       ^^^^^^ @attribute
int print(const char *text, ...);
^^^ @type.builtin
    ^^^^^ @function
          ^^^^^ @keyword.storage.modifier
                ^^^^ @type.builtin
                     ^ @operator
                      ^^^^ @variable.parameter
                            ^^^ @operator
EXPORT struct empty { };
^^^^^^ @attribute
       ^^^^^^ @keyword.storage.type
              ^^^^^ @type
enum kind {
^^^^ @keyword.storage.type
     ^^^^ @type
  FIRST
  ^^^^^ @type.enum.variant
    DEPRECATED(7.55.0, "SECOND") = 3,
    ^^^^^^^^^^ @attribute
               ^^^^^^ @constant.numeric.float
                       ^^^^^^^^ @string
                                 ^ @operator
                                   ^ @constant.numeric.integer
};
OPERATOR(+=, add)
^^^^^^^^ @function
         ^^ @operator
             ^^^ @variable
CATALOG(attribute, 1249) BOOTSTRAP ROWTYPE(75) {
^^^^^^^ @function.macro
        ^^^^^^^^^ @variable
                   ^^^^ @constant.numeric.integer
                         ^^^^^^^^^ @attribute
                                   ^^^^^^^ @attribute
                                           ^^ @constant.numeric.integer
  int a;
  ^^^ @type.builtin
      ^ @variable
}
