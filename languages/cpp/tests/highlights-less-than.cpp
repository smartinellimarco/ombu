void f() {
^^^^ @type.builtin
     ^ @function
    a = b < c && d > e;
    ^ @variable
      ^ @operator
        ^ @variable
          ^ @operator
            ^ @variable
              ^^ @operator
                 ^ @variable
                   ^ @operator
                     ^ @variable
    f(a < b, c > d);
    ^ @function
      ^ @variable
        ^ @operator
          ^ @variable
             ^ @variable
               ^ @operator
                 ^ @variable
    x = a < b ? c : d > e;
    ^ @variable
      ^ @operator
        ^ @variable
          ^ @operator
            ^ @variable
              ^ @operator
                ^ @variable
                  ^ @operator
                    ^ @variable
                      ^ @operator
                        ^ @variable
    y = i < k ? t >> i : 0;
    ^ @variable
      ^ @operator
        ^ @variable
          ^ @operator
            ^ @variable
              ^ @operator
                ^ @variable
                  ^^ @operator
                     ^ @variable
                       ^ @operator
                         ^ @constant.numeric.integer
    a<b, c>(d);
    ^ @function
      ^ @type
         ^ @type
            ^ @variable
    a<b, c> d{e{1}};
    ^ @type
      ^ @type
         ^ @type
            ^ @variable
              ^ @type
                ^ @constant.numeric.integer
    a<(b > c), d<e>> g(h);
    ^ @type
       ^ @variable
         ^ @operator
           ^ @variable
               ^ @variable
                 ^ @type
                     ^ @function
                       ^ @type
    auto k = l<b ? 1 : 2>(m);
    ^^^^ @type.builtin
         ^ @variable
           ^ @operator
             ^ @function
               ^ @variable
                 ^ @operator
                   ^ @constant.numeric.integer
                     ^ @operator
                       ^ @constant.numeric.integer
                          ^ @variable
    debug<T, Tag> = p;
    ^^^^^ @variable
          ^ @type
             ^^^ @type
                  ^ @operator
                    ^ @variable
    for (int i = 0; i < n && j > m; i++) {}
    ^^^ @keyword.control.repeat
         ^^^ @type.builtin
             ^ @variable
               ^ @operator
                 ^ @constant.numeric.integer
                    ^ @variable
                      ^ @operator
                        ^ @variable
                          ^^ @operator
                             ^ @variable
                               ^ @operator
                                 ^ @variable
                                    ^ @variable
                                     ^^ @operator
}
template <std::size_t I>
^^^^^^^^ @keyword.storage.type
          ^^^ @namespace
               ^^^^^^ @type
                      ^ @variable.parameter
requires (I < 3 || I >= 5)
^^^^^^^^ @keyword
          ^ @variable.parameter
            ^ @operator
              ^ @constant.numeric.integer
                ^^ @operator
                   ^ @variable.parameter
                     ^^ @operator
                        ^ @constant.numeric.integer
struct a<I, std::enable_if_t<I >= 10>>;
^^^^^^ @keyword.storage.type
       ^ @type
         ^ @variable.parameter
            ^^^ @namespace
                 ^^^^^^^^^^^ @type
                             ^ @variable.parameter
                               ^^ @operator
                                  ^^ @constant.numeric.integer
