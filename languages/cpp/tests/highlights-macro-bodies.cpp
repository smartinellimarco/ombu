#define BEGIN namespace app { inline namespace v1 {
^^^^^^^ @keyword.directive
        ^^^^^ @constant
              ^^^^^^^^^ @keyword.storage.type
                        ^^^ @namespace
                              ^^^^^^ @keyword.storage.modifier
                                     ^^^^^^^^^ @keyword.storage.type
                                               ^^ @namespace
#define END }}
^^^^^^^ @keyword.directive
        ^^^ @constant
#define ALIAS(x) using x##_list = std::vector<x>
^^^^^^^ @keyword.directive
        ^^^^^ @function.macro
              ^ @variable.parameter
                 ^^^^^ @keyword
                       ^^^^^^^^ @type
                                ^ @operator
                                  ^^^ @namespace
                                       ^^^^^^ @type
                                              ^ @type
#define BOX(T) template <> struct box<T> { using type = T; }
^^^^^^^ @keyword.directive
        ^^^ @function.macro
            ^ @variable.parameter
               ^^^^^^^^ @keyword.storage.type
                           ^^^^^^ @keyword.storage.type
                                  ^^^ @type
                                      ^ @type
                                           ^^^^^ @keyword
                                                 ^^^^ @type
                                                      ^ @operator
                                                        ^ @type
#define LOG ::app::log::Message(__FILE__, __LINE__)
^^^^^^^ @keyword.directive
        ^^^ @constant
              ^^^ @namespace
                   ^^^ @namespace
                        ^^^^^^^ @function
                                ^^^^^^^^ @constant.builtin
                                          ^^^^^^^^ @constant.builtin
#define TYPES , typename A##_t, typename B
^^^^^^^ @keyword.directive
        ^^^^^ @constant
                ^^^^^^^^ @keyword.storage.type
                         ^^^^^ @type
                                ^^^^^^^^ @keyword.storage.type
                                         ^ @type
#define GONE = delete;
^^^^^^^ @keyword.directive
        ^^^^ @constant
             ^ @operator
               ^^^^^^ @keyword.operator

Impl::Impl(Test* parent)
^^^^ @type
      ^^^^ @constructor
           ^^^^ @type
               ^ @operator
                 ^^^^^^ @variable.parameter
    : parent_(parent),
      ^^^^^^^ @variable.other.member
              ^^^^^^ @variable.parameter
      WARNINGS_PUSH_(4355)
      ^^^^^^^^^^^^^^ @attribute
                     ^^^^ @constant.numeric.integer
          reporter_(this) {
          ^^^^^^^^^ @variable.other.member
                    ^^^^ @variable.builtin
}
