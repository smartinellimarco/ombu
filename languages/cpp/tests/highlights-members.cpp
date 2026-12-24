int A::*field = &A::b;
^^^ @type.builtin
    ^ @type
       ^ @operator
        ^^^^^ @variable
              ^ @operator
                ^ @operator
                 ^ @type
                    ^ @variable
void (a::B::*method)(int) const = nullptr;
^^^^ @type.builtin
      ^ @namespace
         ^ @type
            ^ @operator
             ^^^^^^ @variable
                     ^^^ @type.builtin
                          ^^^^^ @keyword.storage.modifier
                                ^ @operator
                                  ^^^^^^^ @constant.builtin
typedef void (A::*callback)() const;
^^^^^^^ @keyword.storage.type
        ^^^^ @type.builtin
              ^ @type
                 ^ @operator
                  ^^^^^^^^ @type
                              ^^^^^ @keyword.storage.modifier
struct C {
^^^^^^ @keyword.storage.type
       ^ @type
  int B::*field;
  ^^^ @type.builtin
      ^ @type
         ^ @operator
          ^^^^^ @variable.other.member
  void (B::*method)(int);
  ^^^^ @type.builtin
        ^ @type
           ^ @operator
            ^^^^^^ @variable.other.member
                    ^^^ @type.builtin
  __host__ __device__ __forceinline__ C(int a) : b(a) {}
  ^^^^^^^^ @attribute
           ^^^^^^^^^^ @attribute
                      ^^^^^^^^^^^^^^^ @attribute
                                      ^ @constructor
                                        ^^^ @type.builtin
                                            ^ @variable.parameter
                                                 ^ @variable.other.member
                                                   ^ @variable.parameter
  __device__ operator bool() { return (this->*method)(1); }
  ^^^^^^^^^^ @attribute
             ^^^^^^^^ @keyword
                      ^^^^ @type.builtin
                               ^^^^^^ @keyword.control.return
                                       ^^^^ @variable.builtin
                                           ^^^ @operator
                                              ^^^^^^ @variable.other.member
                                                      ^ @constant.numeric.integer
  using D = const REMOVE(E) *;
  ^^^^^ @keyword
        ^ @type
          ^ @operator
            ^^^^^ @keyword.storage.modifier
                  ^^^^^^ @function.macro
                         ^ @constant
                            ^ @operator
};
struct F : decltype(make()) {};
^^^^^^ @keyword.storage.type
       ^ @type
           ^^^^^^^^ @keyword.operator
                    ^^^^ @function
int g(C c) {
^^^ @type.builtin
    ^ @function
      ^ @type
        ^ @variable.parameter
  return c.*(&C::b) + VERSION(8, 3.1.0);
  ^^^^^^ @keyword.control.return
         ^ @variable.parameter
          ^^ @operator
             ^ @operator
              ^ @type
                 ^ @variable
                    ^ @operator
                      ^^^^^^^ @function
                              ^ @constant.numeric.integer
                                 ^^^^^ @constant.numeric.float
}
extern "C" typedef int (*h)(int);
^^^^^^ @keyword.storage.modifier
       ^^^ @string
           ^^^^^^^ @keyword.storage.type
                   ^^^ @type.builtin
                        ^ @operator
                         ^ @type
                            ^^^ @type.builtin
API class I {};
^^^ @attribute
    ^^^^^ @keyword.storage.type
          ^ @type
