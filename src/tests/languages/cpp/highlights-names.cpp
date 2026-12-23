import std;
^^^^^^ @keyword.control.import
template <typename T, class... U> requires A<T>
^^^^^^^^ @keyword.storage.type
         ^ @punctuation.bracket
          ^^^^^^^^ @keyword.storage.type
                   ^ @type.parameter
                      ^^^^^ @keyword.storage.type
                               ^ @type.parameter
                                ^ @punctuation.bracket
                                  ^^^^^^^^ @keyword
                                           ^ @type
                                             ^ @type.parameter
auto f(T &&a, U... b, int c = 1) -> decltype(a) { return static_cast<int>(a + b); }
^^^^ @type.builtin
     ^ @function
         ^^ @operator
           ^ @variable.parameter
              ^ @type.parameter
                   ^ @variable.parameter
                          ^ @variable.parameter
                                    ^^^^^^^^ @keyword.operator
                                             ^ @variable.parameter
                                                         ^^^^^^^^^^^ @keyword.operator
                                                                          ^ @variable.parameter
                                                                              ^ @variable.parameter
class A final : public B<int> {
^^^^^ @keyword.storage.type
      ^ @type
        ^^^^^ @keyword.storage.modifier
                ^^^^^^ @keyword.storage.modifier
                       ^ @type
public:
^^^^^^ @keyword.storage.modifier
  explicit A();
  ^^^^^^^^ @keyword.storage.modifier
           ^ @constructor
  ~A() = default;
  ^ @operator
   ^ @constructor
         ^^^^^^^ @keyword.storage.modifier
  A(A &x) = delete;
    ^ @type
      ^ @operator
            ^^^^^^ @keyword.storage.modifier
  virtual void f() const override = 0;
  ^^^^^^^ @keyword.storage.modifier
               ^ @function.method
                         ^^^^^^^^ @keyword.storage.modifier
  bool operator==(const A &);
       ^^^^^^^^ @keyword
               ^^ @operator
  int m_a;
      ^^^ @variable.other.member
};
A::A() : m_a(1) {}
^ @type
   ^ @constructor
         ^^^ @variable.other.member
void A::g() { m_a = this->m_a; }
     ^ @type
        ^ @function
              ^^^ @variable.other.member
                    ^^^^ @variable.builtin
                          ^^^ @variable.other.member
using namespace std::chrono;
^^^^^ @keyword
      ^^^^^^^^^ @keyword.storage.type
                ^^^ @namespace
                     ^^^^^^ @namespace
using Str = std::string;
^^^^^ @keyword
      ^^^ @type
            ^^^ @namespace
                 ^^^^^^ @type
enum class C { Red };
^^^^ @keyword.storage.type
     ^^^^^ @keyword.storage.type
           ^ @type
               ^^^ @type.enum.variant
auto c = C::Red, d = new A(1), e = R"sql(select)sql";
         ^ @type
            ^^^ @type.enum.variant
                     ^^^ @keyword.operator
                         ^ @constructor
                                     ^^^ @label
auto g = [&, y](int z) mutable { return 1_km and z; };
                    ^ @variable.parameter
                       ^^^^^^^ @keyword.storage.modifier
                                         ^^^ @type
                                             ^^^ @keyword.operator
                                                 ^ @variable.parameter
int main() {
  for (auto &e : v) ns::Foo<int>::bar<3>(e);
             ^ @variable
                    ^^ @namespace
                        ^^^ @type
                                  ^^^ @function
                                         ^ @variable
  a.b<int>(); std::move(a); try { throw 1; } catch (...) {}
    ^ @function.method
                   ^^^^ @function
                            ^^^ @keyword.control.exception
                                  ^^^^^ @keyword.control.exception
                                             ^^^^^ @keyword.control.exception
  std::cout << nullptr <=> true; co_return 1;
            ^^ @operator
               ^^^^^^^ @constant.builtin
                       ^^^ @operator
                           ^^^^ @constant.builtin.boolean
                                 ^^^^^^^^^ @keyword.control.return
}
