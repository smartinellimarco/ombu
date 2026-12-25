void f() {
^^^^ @type.builtin
     ^ @function
    A** l = new A*[b];
    ^ @type
     ^^ @operator
        ^ @variable
          ^ @operator
            ^^^ @keyword.operator
                ^ @constructor
                 ^ @operator
                   ^ @variable
    l = new const char*[b + 1]{};
    ^ @variable
      ^ @operator
        ^^^ @keyword.operator
            ^^^^^ @keyword.storage.modifier
                  ^^^^ @type.builtin
                      ^ @operator
                        ^ @variable
                          ^ @operator
                            ^ @constant.numeric.integer
    l = new (a) A*;
    ^ @variable
      ^ @operator
        ^^^ @keyword.operator
             ^ @variable
                ^ @constructor
                 ^ @operator
    l = new (int*[5])();
    ^ @variable
      ^ @operator
        ^^^ @keyword.operator
             ^^^ @type.builtin
                ^ @operator
                  ^ @constant.numeric.integer
    self->Array::operator=(*from);
    ^^^^ @variable
          ^^^^^ @type
                 ^^^^^^^^ @keyword
                         ^ @operator
                           ^ @operator
                            ^^^^ @variable
    String s = operator String() + self->operator String();
    ^^^^^^ @type
           ^ @variable
             ^ @operator
               ^^^^^^^^ @keyword
                        ^^^^^^ @type
                                 ^ @operator
                                   ^^^^ @variable
                                         ^^^^^^^^ @keyword
                                                  ^^^^^^ @type
    a([&receiver = b, pool{*p}, ...e = std::move(f)](int c) {});
    ^ @function
       ^ @operator
        ^^^^^^^^ @variable
                 ^ @operator
                   ^ @variable
                      ^^^^ @variable
                           ^ @operator
                            ^ @variable
                                ^^^ @operator
                                   ^ @variable
                                     ^ @operator
                                       ^^^ @namespace
                                            ^^^^ @function
                                                 ^ @function
                                                     ^^^ @type.builtin
                                                         ^ @variable.parameter
    a == b::c || (throw d(), 0);
    ^ @variable
      ^^ @operator
         ^ @namespace
            ^ @variable
              ^^ @operator
                  ^^^^^ @keyword.control.exception
                        ^ @function
                             ^ @constant.numeric.integer
    int n = noexcept(g(b)) ? 1 : 0;
    ^^^ @type.builtin
        ^ @variable
          ^ @operator
            ^^^^^^^^ @keyword.control.exception
                     ^ @function
                       ^ @variable
                           ^ @operator
                             ^ @constant.numeric.integer
                               ^ @operator
                                 ^ @constant.numeric.integer
    a<uniform, {}, Atom> b;
    ^ @type
      ^^^^^^^ @type
                   ^^^^ @type
                         ^ @variable
    const int c = (std::numeric_limits<int>::min)();
    ^^^^^ @keyword.storage.modifier
          ^^^ @type.builtin
              ^ @variable
                ^ @operator
                   ^^^ @namespace
                        ^^^^^^^^^^^^^^ @type
                                       ^^^ @type.builtin
                                             ^^^ @variable
    auto& impl = v.*&uninit::_M_impl;
    ^^^^ @type.builtin
        ^ @operator
          ^^^^ @variable
               ^ @operator
                 ^ @variable
                  ^^^ @operator
                     ^^^^^^ @namespace
                             ^^^^^^^ @variable
    down{as_down()} += n;
    ^^^^ @type
         ^^^^^^^ @function
                    ^^ @operator
                       ^ @variable
    std::exchange(coro_, {}).destroy();
    ^^^ @namespace
         ^^^^^^^^ @function
                  ^^^^^ @variable
                             ^^^^^^^ @function.method
}
b g() {
^ @type
  ^ @function
    co_yield {1, 2};
    ^^^^^^^^ @keyword.control.return
              ^ @constant.numeric.integer
                 ^ @constant.numeric.integer
    co_return {1.23f};
    ^^^^^^^^^ @keyword.control.return
               ^^^^^ @constant.numeric.float
}
struct S : B<F>, C {
^^^^^^ @keyword.storage.type
       ^ @type
           ^ @type
             ^ @type
                 ^ @type
    S(b&& that) noexcept(noexcept(b{})) requires requires { b{}; } : B<F>{that.first}, C(1), d<e>{} {}
    ^ @constructor
      ^ @type
       ^^ @operator
          ^^^^ @variable.parameter
                ^^^^^^^^ @keyword.control.exception
                         ^^^^^^^^ @keyword.control.exception
                                  ^ @type
                                        ^^^^^^^^ @keyword
                                                 ^^^^^^^^ @keyword
                                                            ^ @type
                                                                     ^ @type
                                                                       ^ @type
                                                                          ^^^^ @variable.parameter
                                                                               ^^^^^ @variable.other.member
                                                                                       ^ @variable.other.member
                                                                                         ^ @constant.numeric.integer
                                                                                             ^ @type
                                                                                               ^ @type
    explicit operator bool() const noexcept { return true; }
    ^^^^^^^^ @keyword.storage.modifier
             ^^^^^^^^ @keyword
                      ^^^^ @type.builtin
                             ^^^^^ @keyword.storage.modifier
                                   ^^^^^^^^ @keyword.control.exception
                                              ^^^^^^ @keyword.control.return
                                                     ^^^^ @constant.builtin.boolean
    [[nodiscard]] friend constexpr bool operator<=(const S& i, const S& j) requires (a<b>) { return true; }
      ^^^^^^^^^ @attribute
                  ^^^^^^ @keyword.storage.modifier
                         ^^^^^^^^^ @keyword.storage.modifier
                                   ^^^^ @type.builtin
                                        ^^^^^^^^ @keyword
                                                ^^ @operator
                                                   ^^^^^ @keyword.storage.modifier
                                                         ^ @type
                                                          ^ @operator
                                                            ^ @variable.parameter
                                                               ^^^^^ @keyword.storage.modifier
                                                                     ^ @type
                                                                      ^ @operator
                                                                        ^ @variable.parameter
                                                                           ^^^^^^^^ @keyword
                                                                                     ^ @variable
                                                                                       ^ @type
                                                                                             ^^^^^^ @keyword.control.return
                                                                                                    ^^^^ @constant.builtin.boolean
    friend typename Base::Super;
    ^^^^^^ @keyword.storage.modifier
           ^^^^^^^^ @keyword.storage.type
                    ^^^^ @type
                          ^^^^^ @type
    double MCALLCONV operator()(char, int&) const;
    ^^^^^^ @type.builtin
           ^^^^^^^^^ @attribute
                     ^^^^^^^^ @keyword
                             ^^ @operator
                                ^^^^ @type.builtin
                                      ^^^ @type.builtin
                                         ^ @operator
                                            ^^^^^ @keyword.storage.modifier
    S& __stdcall operator=(int a);
    ^ @type
     ^ @operator
       ^^^^^^^^^ @attribute
                 ^^^^^^^^ @keyword
                         ^ @operator
                           ^^^ @type.builtin
                               ^ @variable.parameter
    int c alignas(8), d alignas(16) = 1;
    ^^^ @type.builtin
        ^ @variable.other.member
          ^^^^^^^ @keyword.storage.modifier
                  ^ @constant.numeric.integer
                      ^ @variable.other.member
                        ^^^^^^^ @keyword.storage.modifier
                                ^^ @constant.numeric.integer
                                    ^ @operator
                                      ^ @constant.numeric.integer
    int e : 3 = 1, g : (1 + 2){2};
    ^^^ @type.builtin
        ^ @variable.other.member
            ^ @constant.numeric.integer
              ^ @operator
                ^ @constant.numeric.integer
                   ^ @variable.other.member
                        ^ @constant.numeric.integer
                          ^ @operator
                            ^ @constant.numeric.integer
                               ^ @constant.numeric.integer
    static SizeType constexpr kMask = 1;
    ^^^^^^ @keyword.storage.modifier
           ^^^^^^^^ @type
                    ^^^^^^^^^ @keyword.storage.modifier
                              ^^^^^ @variable.other.member
                                    ^ @operator
                                      ^ @constant.numeric.integer
};
template <class A, class Q> using a = b<A, Q::template fn>;
^^^^^^^^ @keyword.storage.type
          ^^^^^ @keyword.storage.type
                ^ @type.parameter
                   ^^^^^ @keyword.storage.type
                         ^ @type.parameter
                            ^^^^^ @keyword
                                  ^ @type
                                    ^ @operator
                                      ^ @type
                                        ^ @type.parameter
                                           ^ @type
                                              ^^^^^^^^ @keyword.storage.type
                                                       ^^ @type
template <some_concept A = int*, lookup_tag Tag = void, class = if_t<a<A>, B>> int h(A*... args);
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^^^^^ @type
                       ^ @variable.parameter
                         ^ @operator
                           ^^^ @type.builtin
                              ^ @operator
                                 ^^^^^^^^^^ @type
                                            ^^^ @variable.parameter
                                                ^ @operator
                                                  ^^^^ @type.builtin
                                                        ^^^^^ @keyword.storage.type
                                                              ^ @operator
                                                                ^^^^ @type
                                                                     ^ @type
                                                                       ^ @variable.parameter
                                                                           ^ @type
                                                                               ^^^ @type.builtin
                                                                                   ^ @function
                                                                                     ^ @variable.parameter
                                                                                      ^^^^ @operator
                                                                                           ^^^^ @variable.parameter
template <class T> concept C = requires(T a) { requires !N || D<T>; { a } -> E<T>; };
^^^^^^^^ @keyword.storage.type
          ^^^^^ @keyword.storage.type
                ^ @type.parameter
                   ^^^^^^^ @keyword
                           ^ @type
                             ^ @operator
                               ^^^^^^^^ @keyword
                                        ^ @type.parameter
                                          ^ @variable.parameter
                                               ^^^^^^^^ @keyword
                                                        ^ @operator
                                                         ^ @constant
                                                           ^^ @operator
                                                              ^ @constant
                                                                ^ @type.parameter
                                                                      ^ @variable.parameter
                                                                             ^ @type
                                                                               ^ @type.parameter
struct a<R(A..., ...) const && noexcept> {};
^^^^^^ @keyword.storage.type
       ^ @type
         ^ @type
           ^ @type
            ^^^ @operator
                 ^^^ @operator
                      ^^^^^ @keyword.storage.modifier
                            ^^ @operator
                               ^^^^^^^^ @keyword.control.exception
enum class Type { A [[deprecated("a")]] = 1, B __attribute__((deprecated)) = 2 };
^^^^ @keyword.storage.type
     ^^^^^ @keyword.storage.type
           ^^^^ @type
                  ^ @type.enum.variant
                      ^^^^^^^^^^ @attribute
                                 ^^^ @string
                                        ^ @operator
                                          ^ @constant.numeric.integer
                                             ^ @type.enum.variant
                                               ^^^^^^^^^^^^^ @attribute
                                                              ^^^^^^^^^^ @attribute
                                                                           ^ @operator
                                                                             ^ @constant.numeric.integer
const Char (&check(const Char (&a)[N]) noexcept)[N];
^^^^^ @keyword.storage.modifier
      ^^^^ @type
            ^ @operator
             ^^^^^ @function
                   ^^^^^ @keyword.storage.modifier
                         ^^^^ @type
                               ^ @operator
                                ^ @variable.parameter
                                   ^ @constant
                                       ^^^^^^^^ @keyword.control.exception
                                                 ^ @constant
