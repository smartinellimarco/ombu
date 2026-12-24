export A;
^^^^^^ @keyword.storage.modifier
       ^ @type
export { A, struct B };
^^^^^^ @keyword.storage.modifier
         ^ @type
            ^^^^^^ @keyword.storage.type
                   ^ @type
export float<3> top;
^^^^^^ @keyword.storage.modifier
       ^^^^^ @type.builtin
             ^ @constant.numeric.integer
                ^^^ @variable

template <typename T, int N> noinline T sum(T a, uniform int b = N);
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @keyword.storage.type
                   ^ @type.parameter
                      ^^^ @type.builtin
                          ^ @variable.parameter
                             ^^^^^^^^ @keyword.storage.modifier
                                      ^ @type.parameter
                                        ^^^ @function
                                            ^ @type.parameter
                                              ^ @variable.parameter
                                                 ^^^^^^^ @keyword.storage.modifier
                                                         ^^^ @type.builtin
                                                             ^ @variable.parameter
                                                               ^ @operator
                                                                 ^ @variable.parameter
template int sum<int, 4>(int a, uniform int b);
^^^^^^^^ @keyword.storage.type
         ^^^ @type.builtin
             ^^^ @function
                 ^^^ @type.builtin
                      ^ @constant.numeric.integer
                         ^^^ @type.builtin
                             ^ @variable.parameter
                                ^^^^^^^ @keyword.storage.modifier
                                        ^^^ @type.builtin
                                            ^ @variable.parameter

__declspec(safe, cost1) static inline float<3> operator+(float<3> a, float<3> &b);
^^^^^^^^^^ @attribute
           ^^^^ @attribute
                 ^^^^^ @attribute
                        ^^^^^^ @keyword.storage.modifier
                               ^^^^^^ @keyword.storage.modifier
                                      ^^^^^ @type.builtin
                                            ^ @constant.numeric.integer
                                               ^^^^^^^^ @keyword.operator
                                                       ^ @operator
                                                         ^^^^^ @type.builtin
                                                               ^ @constant.numeric.integer
                                                                  ^ @variable.parameter
                                                                     ^^^^^ @type.builtin
                                                                           ^ @constant.numeric.integer
                                                                              ^ @operator
                                                                               ^ @variable.parameter

export void run(uniform float in[], uniform int count) {
^^^^^^ @keyword.storage.modifier
       ^^^^ @type.builtin
            ^^^ @function
                ^^^^^^^ @keyword.storage.modifier
                        ^^^^^ @type.builtin
                              ^^ @variable.parameter
                                    ^^^^^^^ @keyword.storage.modifier
                                            ^^^ @type.builtin
                                                ^^^^^ @variable.parameter
    foreach (i = 0...count, j = 1 ... 4) {
    ^^^^^^^ @keyword.control.repeat
             ^ @variable
               ^ @operator
                 ^ @constant.numeric.integer
                  ^^^ @operator
                     ^^^^^ @variable.parameter
                            ^ @variable
                              ^ @operator
                                ^ @constant.numeric.integer
                                  ^^^ @operator
                                      ^ @constant.numeric.integer
        in[i] += programIndex;
        ^^ @variable.parameter
           ^ @variable
              ^^ @operator
                 ^^^^^^^^^^^^ @variable.builtin
    }
    foreach_tiled (y = 0 ... count)
    ^^^^^^^^^^^^^ @keyword.control.repeat
                   ^ @variable
                     ^ @operator
                       ^ @constant.numeric.integer
                         ^^^ @operator
                             ^^^^^ @variable.parameter
        in[y] = 0.5f;
        ^^ @variable.parameter
           ^ @variable
              ^ @operator
                ^^^^ @constant.numeric.float
    foreach_active (i)
    ^^^^^^^^^^^^^^ @keyword.control.repeat
                    ^ @variable
        in[i] = 1;
        ^^ @variable.parameter
           ^ @variable
              ^ @operator
                ^ @constant.numeric.integer
    foreach_unique (v in b) {
    ^^^^^^^^^^^^^^ @keyword.control.repeat
                    ^ @variable
                      ^^ @keyword.control.repeat
                         ^ @variable
        cwhile (v > 0) { v--; }
        ^^^^^^ @keyword.control.repeat
                ^ @variable
                  ^ @operator
                    ^ @constant.numeric.integer
                         ^ @variable
                          ^^ @operator
    }
    cdo { count--; } while (count);
    ^^^ @keyword.control.repeat
          ^^^^^ @variable.parameter
               ^^ @operator
                     ^^^^^ @keyword.control.repeat
                            ^^^^^ @variable.parameter
    cfor (int k = 0; k < 4; k++) { }
    ^^^^ @keyword.control.repeat
          ^^^ @type.builtin
              ^ @variable
                ^ @operator
                  ^ @constant.numeric.integer
                     ^ @variable
                       ^ @operator
                         ^ @constant.numeric.integer
                            ^ @variable
                             ^^ @operator
    soa<8> Point points[4];
    ^^^ @keyword.storage.modifier
        ^ @constant.numeric.integer
           ^^^^^ @type
                 ^^^^^^ @variable
                        ^ @constant.numeric.integer
    uniform int * uniform p = uniform new uniform int[4];
    ^^^^^^^ @keyword.storage.modifier
            ^^^ @type.builtin
                ^ @operator
                  ^^^^^^^ @keyword.storage.modifier
                          ^ @variable
                            ^ @operator
                              ^^^^^^^ @keyword.storage.modifier
                                      ^^^ @keyword.operator
                                          ^^^^^^^ @keyword.storage.modifier
                                                  ^^^ @type.builtin
                                                      ^ @constant.numeric.integer
    delete[] p;
    ^^^^^^ @keyword.operator
             ^ @variable
    launch[4, 4] work(a);
    ^^^^^^ @keyword.control
           ^ @constant.numeric.integer
              ^ @constant.numeric.integer
                 ^^^^ @function
                      ^ @variable
    sync;
    ^^^^ @keyword.control
    float b = @llvm.sqrt.v4f32(a);
    ^^^^^ @type.builtin
          ^ @variable
            ^ @operator
              ^^^^^^^^^^^^^^^^ @function.builtin
                               ^ @variable
    int64 c = sum<int, 4>(1, 2);
    ^^^^^ @type.builtin
          ^ @variable
            ^ @operator
              ^^^ @function
                  ^^^ @type.builtin
                       ^ @constant.numeric.integer
                          ^ @constant.numeric.integer
                             ^ @constant.numeric.integer
}
