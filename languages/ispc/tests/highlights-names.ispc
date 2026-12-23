export void add(uniform float a[], varying int b, uniform int count) {
^^^^^^ @keyword.storage.modifier
       ^^^^ @type.builtin
            ^^^ @function
                ^^^^^^^ @keyword.storage.modifier
                        ^^^^^ @type.builtin
                              ^ @variable.parameter
                                   ^^^^^^^ @keyword.storage.modifier
                                           ^^^ @type.builtin
                                               ^ @variable.parameter
                                                  ^^^^^^^ @keyword.storage.modifier
                                                          ^^^ @type.builtin
                                                              ^^^^^ @variable.parameter
    foreach (i = 0 ... count) {
    ^^^^^^^ @keyword.control.repeat
             ^ @variable
               ^ @operator
                 ^ @constant.numeric.integer
                   ^^^ @operator
                       ^^^^^ @variable.parameter
        a[i] = sqrt(a[i]) + programIndex;
        ^ @variable.parameter
          ^ @variable
             ^ @operator
               ^^^^ @function.builtin
                    ^ @variable.parameter
                      ^ @variable
                          ^ @operator
                            ^^^^^^^^^^^^ @variable.builtin
    }
    foreach_active (index) {
    ^^^^^^^^^^^^^^ @keyword.control.repeat
                    ^^^^^ @variable
        print("%", index);
        ^^^^^ @function.builtin
              ^^^ @string
                   ^^^^^ @variable
    }
    cif (b > 0) {
    ^^^ @keyword.control.conditional
         ^ @variable.parameter
           ^ @operator
             ^ @constant.numeric.integer
        b = 1;
        ^ @variable.parameter
          ^ @operator
            ^ @constant.numeric.integer
    }
    cfor (int j = 0; j < 3; j++) unmasked {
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
                                 ^^^^^^^^ @keyword.storage.modifier
        b += j;
        ^ @variable.parameter
          ^^ @operator
             ^ @variable
    }
    launch[count] run(a);
    ^^^^^^ @keyword.control
           ^^^^^ @variable.parameter
                  ^^^ @function
                      ^ @variable.parameter
    sync;
    ^^^^ @keyword.control
    float<4> color;
    ^^^^^ @type.builtin
          ^ @constant.numeric.integer
             ^^^^^ @variable
    uniform float *uniform more = uniform new float[count];
    ^^^^^^^ @keyword.storage.modifier
            ^^^^^ @type.builtin
                  ^ @operator
                   ^^^^^^^ @keyword.storage.modifier
                           ^^^^ @variable
                                ^ @operator
                                  ^^^^^^^ @keyword.storage.modifier
                                          ^^^ @keyword.operator
                                              ^^^^^ @type.builtin
                                                    ^^^^^ @variable.parameter
    delete[] more;
    ^^^^^^ @keyword.operator
             ^^^^ @variable
}
task void run(uniform float a[]) {
^^^^ @keyword.storage.modifier
     ^^^^ @type.builtin
          ^^^ @function
              ^^^^^^^ @keyword.storage.modifier
                      ^^^^^ @type.builtin
                            ^ @variable.parameter
    uniform int64 id = taskIndex;
    ^^^^^^^ @keyword.storage.modifier
            ^^^^^ @type.builtin
                  ^^ @variable
                     ^ @operator
                       ^^^^^^^^^ @variable.builtin
}
struct Point { float x, y; };
^^^^^^ @keyword.storage.type
       ^^^^^ @type
               ^^^^^ @type.builtin
                     ^ @variable.other.member
                        ^ @variable.other.member
typedef soa<8> Point Points;
^^^^^^^ @keyword.storage.type
        ^^^ @keyword.storage.modifier
            ^ @constant.numeric.integer
               ^^^^^ @type
                     ^^^^^^ @type
template <typename T> noinline T twice(T value) {
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @keyword.storage.type
                   ^ @type.parameter
                      ^^^^^^^^ @keyword.storage.modifier
                               ^ @type.parameter
                                 ^^^^^ @function
                                       ^ @type.parameter
                                         ^^^^^ @variable.parameter
    return value * 2;
    ^^^^^^ @keyword.control.return
           ^^^^^ @variable.parameter
                 ^ @operator
                   ^ @constant.numeric.integer
}
static const float half = 0.5f;
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.modifier
             ^^^^^ @type.builtin
                   ^^^^ @variable
                        ^ @operator
                          ^^^^ @constant.numeric.float
#define WIDTH TARGET_WIDTH
^^^^^^^ @keyword.directive
        ^^^^^ @constant
              ^^^^^^^^^^^^ @constant.builtin
