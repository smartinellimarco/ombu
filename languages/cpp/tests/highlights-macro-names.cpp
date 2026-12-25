class NAME_OF(a, b) : public c {
^^^^^ @keyword.storage.type
      ^^^^^^^ @function.macro
              ^ @variable
                 ^ @variable
                      ^^^^^^ @keyword.storage.modifier
                             ^ @type
  int d;
  ^^^ @type.builtin
      ^ @variable.other.member
};
#define BASE(a) class a : public b { public: void c() {
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^^ @keyword.storage.type
                      ^ @type
                          ^^^^^^ @keyword.storage.modifier
                                 ^ @type
                                     ^^^^^^ @keyword.storage.modifier
                                             ^^^^ @type.builtin
                                                  ^ @function.method
#define KIND(a) enum class a : int { first,
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^ @keyword.storage.type
                     ^^^^^ @keyword.storage.type
                           ^ @type
                               ^^^ @type.builtin
                                     ^^^^^ @type.enum.variant
