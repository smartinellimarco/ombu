_Success_(return == 0) _Check_return_ _ACRTIMP errno_t __cdecl get(_Out_z_ char** a, _In_reads_(b) const int* c);
^^^^^^^^^ @attribute
          ^^^^^^ @keyword.control.return
                 ^^ @operator
                    ^ @constant.numeric.integer
                       ^^^^^^^^^^^^^^ @attribute
                                      ^^^^^^^^ @attribute
                                               ^^^^^^^ @type
                                                       ^^^^^^^ @attribute
                                                               ^^^ @function
                                                                   ^^^^^^^ @attribute
                                                                           ^^^^ @type.builtin
                                                                               ^^ @operator
                                                                                  ^ @variable.parameter
                                                                                     ^^^^^^^^^^ @attribute
                                                                                                ^ @variable
                                                                                                   ^^^^^ @keyword.storage.modifier
                                                                                                         ^^^ @type.builtin
                                                                                                            ^ @operator
                                                                                                              ^ @variable.parameter
Py_Weak(PyObject*) PyLong_From(void*);
^^^^^^^ @function.macro
        ^^^^^^^^ @type
                ^ @operator
                   ^^^^^^^^^^^ @function
                               ^^^^ @type.builtin
                                   ^ @operator
FOO_PRAGMA(clang diagnostic ignored "-Wfoo")
^^^^^^^^^^ @function
           ^^^^^ @attribute
                 ^^^^^^^^^^ @type
                            ^^^^^^^ @variable
                                    ^^^^^^^ @string
__extension__ using a = unsigned __int128;
^^^^^^^^^^^^^ @keyword.storage.modifier
              ^^^^^ @keyword
                    ^ @type
                      ^ @operator
                        ^^^^^^^^^^^^^^^^^ @type.builtin
using a::FOO(b);
^^^^^ @keyword
      ^ @namespace
         ^^^ @function
             ^ @variable
RGB5x5_TRAITS(to_bgr, 3)
^^^^^^^^^^^^^ @function
              ^^^^^^ @variable
                      ^ @constant.numeric.integer
RGB5x5_TRAITS(to_bgra, 4)
^^^^^^^^^^^^^ @function
              ^^^^^^^ @variable
                       ^ @constant.numeric.integer
#if FOO(BAR, < 1920) || (defined(A) ? B : C)
^^^ @keyword.directive
    ^^^ @function
        ^^^ @constant
             ^ @operator
               ^^^^ @constant.numeric.integer
                     ^^ @operator
                         ^^^^^^^ @keyword.directive
                                 ^ @constant
                                    ^ @operator
                                      ^ @constant
                                        ^ @operator
                                          ^ @constant
#endif
^^^^^^ @keyword.directive
class a {
^^^^^ @keyword.storage.type
      ^ @type
    FOO_PRIVATE:
    ^^^^^^^^^^^ @keyword.storage.modifier
    Foo_assert((a & b) == c);
    ^^^^^^^^^^ @function
                ^ @variable
                  ^ @operator
                    ^ @variable
                       ^^ @operator
                          ^ @variable
    int d;
    ^^^ @type.builtin
        ^ @variable.other.member
};
template(typename I, typename O)(
^^^^^^^^ @keyword.storage.type
         ^^^^^^^^ @keyword.storage.type
                  ^ @type.parameter
                     ^^^^^^^^ @keyword.storage.type
                              ^ @type.parameter
    requires a<I> AND b<O>)
    ^^^^^^^^ @keyword
             ^ @type
               ^ @type.parameter
                      ^ @type
                        ^ @type.parameter
constexpr a<I> f(I a);
^^^^^^^^^ @keyword.storage.modifier
          ^ @type
            ^ @type.parameter
               ^ @function
                 ^ @type.parameter
                   ^ @variable.parameter
template <TYPE_CONSTRAINT(integral) T> int g();
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^^^^^^^^ @function.macro
                          ^^^^^^^^ @variable
                                    ^ @variable.parameter
                                       ^^^ @type.builtin
                                           ^ @function
void f() {
^^^^ @type.builtin
     ^ @function
    CHECK(decltype(a), const int &, typename A::b);
    ^^^^^ @function
          ^^^^^^^^ @keyword.operator
                   ^ @variable
                       ^^^^^ @keyword.storage.modifier
                             ^^^ @type.builtin
                                 ^ @operator
                                    ^^^^^^^^ @keyword.storage.type
                                             ^ @type
                                                ^ @type
    CHECK((get<I>(t) == g(I)) && ...);
    ^^^^^ @function
           ^^^ @function
               ^ @type
                  ^ @variable
                     ^^ @operator
                        ^ @function
                          ^ @constant
                              ^^ @operator
                                 ^^^ @operator
    CHECK(int() const, throw b, noexcept(c) == d);
    ^^^^^ @function
          ^^^ @type.builtin
                ^^^^^ @keyword.storage.modifier
                       ^^^^^ @keyword.control.exception
                             ^ @variable
                                ^^^^^^^^ @keyword.control.exception
                                         ^ @variable
                                            ^^ @operator
                                               ^ @variable
}
