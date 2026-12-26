template custom extern_c parallel A {
^^^^^^^^ @keyword.storage.type
         ^^^^^^ @keyword.storage.modifier
                ^^^^^^^^ @keyword.storage.modifier
                         ^^^^^^^^ @keyword.storage.modifier
                                  ^ @type
    input signal a;
    ^^^^^ @keyword.storage.modifier
          ^^^^^^ @keyword.storage.type
                 ^ @variable
    signal output {b} (c, d[2]) <== e;
    ^^^^^^ @keyword.storage.type
           ^^^^^^ @keyword.storage.modifier
                   ^ @attribute
                       ^ @variable
                          ^ @variable
                            ^ @constant.numeric.integer
                                ^^^ @operator
                                    ^ @variable
    Point input {b} f[2];
    ^^^^^ @type
          ^^^^^ @keyword.storage.modifier
                 ^ @attribute
                    ^ @variable
                      ^ @constant.numeric.integer
    input Point(2) g;
    ^^^^^ @keyword.storage.modifier
          ^^^^^ @type
                ^ @constant.numeric.integer
                   ^ @variable
    Point h, i;
    ^^^^^ @type
          ^ @variable
             ^ @variable
    var (j, k) = l;
    ^^^ @keyword.storage.type
         ^ @variable
            ^ @variable
               ^ @operator
                 ^ @variable
    component (m, n) = o;
    ^^^^^^^^^ @keyword.storage.type
               ^ @variable
                  ^ @variable
                     ^ @operator
                       ^ @variable
    component p = parallel B(1)(q, _);
    ^^^^^^^^^ @keyword.storage.type
              ^ @variable
                ^ @operator
                  ^^^^^^^^ @keyword.storage.modifier
                           ^ @type
                             ^ @constant.numeric.integer
                                ^ @variable
                                   ^ @variable.builtin
    (r, _) <== C()(s <== t);
     ^ @variable
        ^ @variable.builtin
           ^^^ @operator
               ^ @type
                   ^ @variable
                     ^^^ @operator
                         ^ @variable
    log("u", 0x6a09E667);
    ^^^ @function.builtin
        ^^^ @string
             ^^^^^^^^^^ @constant.numeric.integer
}
bus Point(n) {
^^^ @keyword.storage.type
    ^^^^^ @type
          ^ @constant
    signal x[n];
    ^^^^^^ @keyword.storage.type
           ^ @variable
             ^ @constant
}
component main {public [a]} = A();
^^^^^^^^^ @keyword.storage.type
          ^^^^ @variable.builtin
                ^^^^^^ @keyword.storage.modifier
                        ^ @variable.parameter
                            ^ @operator
                              ^ @type
