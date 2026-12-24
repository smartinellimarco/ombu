template <typename T, typename U = std::vector<std::pair<int, T>>>
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @keyword.storage.type
                   ^ @type.parameter
                      ^^^^^^^^ @keyword.storage.type
                               ^ @type.parameter
                                 ^ @operator
                                   ^^^ @namespace
                                        ^^^^^^ @type
                                               ^^^ @namespace
                                                    ^^^^ @type
                                                         ^^^ @type.builtin
                                                              ^ @type.parameter
bool operator==(const T &a, const U &b) = delete;
^^^^ @type.builtin
     ^^^^^^^^ @keyword
             ^^ @operator
                ^^^^^ @keyword.storage.modifier
                      ^ @type.parameter
                        ^ @operator
                         ^ @variable.parameter
                            ^^^^^ @keyword.storage.modifier
                                  ^ @type.parameter
                                    ^ @operator
                                     ^ @variable.parameter
                                        ^ @operator
                                          ^^^^^^ @keyword.storage.modifier

extern template class Big<4>;
       ^^^^^^^^ @keyword.storage.type
                ^^^^^ @keyword.storage.type
                      ^^^ @type
                          ^ @constant.numeric.integer

template <class T>
^^^^^^^^ @keyword.storage.type
          ^^^^^ @keyword.storage.type
                ^ @type.parameter
requires Small<T>
^^^^^^^^ @keyword
         ^^^^^ @type
               ^ @type.parameter
struct Box {
^^^^^^ @keyword.storage.type
       ^^^ @type
  std::unique_ptr<std::vector<A<C>>, B> all;
  ^^^ @namespace
       ^^^^^^^^^^ @type
                  ^^^ @namespace
                       ^^^^^^ @type
                              ^ @type
                                ^ @type
                                     ^ @type
                                        ^^^ @variable.other.member
  static constexpr bool small = sizeof(T) < 8;
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^^^^ @keyword.storage.modifier
                   ^^^^ @type.builtin
                        ^^^^^ @variable.other.member
                              ^ @operator
                                ^^^^^^ @keyword.operator
                                       ^ @type.parameter
                                          ^ @operator
                                            ^ @constant.numeric.integer
  decltype(auto) get() && { return std::move(*this).template at<0>(); }
  ^^^^^^^^ @keyword.operator
           ^^^^ @type.builtin
                 ^^^ @function.method
                       ^^ @operator
                            ^^^^^^ @keyword.control.return
                                   ^^^ @namespace
                                        ^^^^ @function
                                             ^ @operator
                                              ^^^^ @variable.builtin
                                                    ^^^^^^^^ @keyword.storage.type
                                                             ^^ @function.method
                                                                ^ @constant.numeric.integer
};

void run() {
^^^^ @type.builtin
     ^^^ @function
  auto [key, value] = *map.find(1);
  ^^^^ @type.builtin
        ^^^ @variable
             ^^^^^ @variable
                    ^ @operator
                      ^ @operator
                       ^^^ @variable
                           ^^^^ @function.method
                                ^ @constant.numeric.integer
  (a = 1, b = 2);
   ^ @variable
     ^ @operator
       ^ @constant.numeric.integer
          ^ @variable
            ^ @operator
              ^ @constant.numeric.integer
  (this->*method)(1);
   ^^^^ @variable.builtin
       ^^^ @operator
          ^^^^^^ @variable.other.member
                  ^ @constant.numeric.integer
  auto add = [&, n = 1]<typename T>(T a) mutable -> T { return a + n; };
  ^^^^ @type.builtin
       ^^^ @variable
           ^ @operator
              ^ @operator
                 ^ @variable
                   ^ @operator
                     ^ @constant.numeric.integer
                        ^^^^^^^^ @keyword.storage.type
                                 ^ @type.parameter
                                    ^ @type.parameter
                                      ^ @variable.parameter
                                         ^^^^^^^ @keyword.storage.modifier
                                                    ^ @type.parameter
                                                        ^^^^^^ @keyword.control.return
                                                               ^ @variable.parameter
                                                                 ^ @operator
                                                                   ^ @variable
  if (auto it = all.find(key); it != all.end()) {
  ^^ @keyword.control.conditional
      ^^^^ @type.builtin
           ^^ @variable
              ^ @operator
                ^^^ @variable
                    ^^^^ @function.method
                         ^^^ @variable
                               ^^ @variable
                                  ^^ @operator
                                     ^^^ @variable
                                         ^^^ @function.method
    for (; int left = next();) {
    ^^^ @keyword.control.repeat
           ^^^ @type.builtin
               ^^^^ @variable
                    ^ @operator
                      ^^^^ @function
      a.~Box<int>();
      ^ @variable
        ^ @operator
         ^^^ @constructor
             ^^^ @type.builtin
    }
  }
}
