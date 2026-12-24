class EXPORT Shape final : public Base {
^^^^^ @keyword.storage.type
      ^^^^^^ @attribute
             ^^^^^ @type
                   ^^^^^ @keyword.storage.modifier
                           ^^^^^^ @keyword.storage.modifier
                                  ^^^^ @type
  Q_OBJECT
  ^^^^^^^^ @constant
public slots:
^^^^^^^^^^^^ @keyword.storage.modifier
  FOO_DISALLOW(Shape);
  ^^^^^^^^^^^^ @function
               ^^^^^ @variable
  explicit Shape(int a) noexcept(true) : a_(a) {}
  ^^^^^^^^ @keyword.storage.modifier
           ^^^^^ @constructor
                 ^^^ @type.builtin
                     ^ @variable.parameter
                        ^^^^^^^^ @keyword.control.exception
                                 ^^^^ @constant.builtin.boolean
                                         ^^ @variable.other.member
                                            ^ @variable.parameter
  template <typename... Args>
  ^^^^^^^^ @keyword.storage.type
            ^^^^^^^^ @keyword.storage.type
                    ^^^ @operator
                        ^^^^ @type.parameter
  explicit Shape(std::in_place_t, Args&&... args);
  ^^^^^^^^ @keyword.storage.modifier
           ^^^^^ @constructor
                 ^^^ @namespace
                      ^^^^^^^^^^ @type
                                  ^^^^ @type.parameter
                                      ^^^^^ @operator
                                            ^^^^ @variable.parameter
  DEPRECATED int area() const LOCKS(mu_);
  ^^^^^^^^^^ @attribute
             ^^^ @type.builtin
                 ^^^^ @function.method
                        ^^^^^ @keyword.storage.modifier
                              ^^^^^ @attribute
                                    ^^^ @variable
  int a_ GUARDED_BY(mu_) = 0;
  ^^^ @type.builtin
      ^^ @variable.other.member
         ^^^^^^^^^^ @attribute
                    ^^^ @variable
                         ^ @operator
                           ^ @constant.numeric.integer
};

TEST(Shape, Area) {
^^^^ @function.macro
     ^^^^^ @variable
            ^^^^ @variable
  EXPECT_TRUE(a::b<c::D<E>>());
  ^^^^^^^^^^^ @function
              ^ @namespace
                 ^ @function
                   ^ @namespace
                      ^ @type
                        ^ @type
  EXPECT_DEATH({ run(); }, "no");
  ^^^^^^^^^^^^ @function
                 ^^^ @function
                           ^^^^ @string
  FOREACH(const auto &a, all) {
  ^^^^^^^ @function.macro
          ^^^^^ @keyword.storage.modifier
                ^^^^ @type.builtin
                     ^ @operator
                      ^ @variable
                         ^^^ @variable
    use(a);
    ^^^ @function
        ^ @variable
  }
  return STATUS(1) << "two" PRIu64 "three";
  ^^^^^^ @keyword.control.return
         ^^^^^^ @function
                ^ @constant.numeric.integer
                   ^^ @operator
                      ^^^^^ @string
                            ^^^^^^ @variable
                                   ^^^^^^^ @string
}

TEST(Shape, Locked)
^^^^ @function.macro
     ^^^^^ @variable
            ^^^^^^ @variable
NO_ANALYSIS {
^^^^^^^^^^^ @attribute
  run();
  ^^^ @function
}

BENCHMARK(run)
^^^^^^^^^ @function
          ^^^ @variable
    ->Arg(1);
      ^^^ @function.method
          ^ @constant.numeric.integer
using std::make_unique INLINE_ME;
^^^^^ @keyword
      ^^^ @namespace
           ^^^^^^^^^^^ @variable
                       ^^^^^^^^^ @attribute
