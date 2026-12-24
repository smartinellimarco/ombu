int a;
^^^ @type.builtin
    ^ @variable
#endif
^^^^^^ @keyword.directive
void b(void) {
^^^^ @type.builtin
     ^ @function
       ^^^^ @type.builtin
    c();
    ^ @function
#else
^^^^^ @keyword.directive
    d();
    ^ @function
#elif E > 1
^^^^^ @keyword.directive
      ^ @constant
        ^ @operator
          ^ @constant.numeric.integer
    e();
    ^ @function
}
#elifdef F
^^^^^^^^ @keyword.directive
struct G {
^^^^^^ @keyword.storage.type
       ^ @type
    int g;
    ^^^ @type.builtin
        ^ @variable.other.member
#endif
^^^^^^ @keyword.directive
};
enum {
^^^^ @keyword.storage.type
    H,
    ^ @type.enum.variant
#endif
^^^^^^ @keyword.directive
    I
    ^ @type.enum.variant
};
int j = 1 +
^^^ @type.builtin
    ^ @variable
      ^ @operator
        ^ @constant.numeric.integer
          ^ @operator
#endif
^^^^^^ @keyword.directive
    2;
    ^ @constant.numeric.integer
