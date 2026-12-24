template <typename T>
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @keyword.storage.type
                   ^ @type.parameter
__global__ __launch_bounds__(256) void run(T *__restrict__ a) {
^^^^^^^^^^ @keyword.storage.modifier
           ^^^^^^^^^^^^^^^^^ @keyword.storage.modifier
                             ^^^ @constant.numeric.integer
                                  ^^^^ @type.builtin
                                       ^^^ @function
                                           ^ @type.parameter
                                             ^ @operator
                                              ^^^^^^^^^^^^ @keyword.storage.modifier
                                                           ^ @variable.parameter
  __shared__ T all[BLOCK];
  ^^^^^^^^^^ @keyword.storage.modifier
             ^ @type.parameter
               ^^^ @variable
                   ^^^^^ @constant
  auto twice = [] __device__(T b) { return b * 2; };
  ^^^^ @type.builtin
       ^^^^^ @variable
             ^ @operator
                  ^^^^^^^^^^ @keyword.storage.modifier
                             ^ @type.parameter
                               ^ @variable.parameter
                                    ^^^^^^ @keyword.control.return
                                           ^ @variable.parameter
                                             ^ @operator
                                               ^ @constant.numeric.integer
}

struct __align__(16) Pair {
^^^^^^ @keyword.storage.type
       ^^^^^^^^^ @attribute
                 ^^ @constant.numeric.integer
                     ^^^^ @type
  float a, b;
  ^^^^^ @type.builtin
        ^ @variable.other.member
           ^ @variable.other.member
};

typedef __declspec(align(8)) struct __device_builtin__ {
^^^^^^^ @keyword.storage.type
        ^^^^^^^^^^ @attribute
                   ^^^^^ @function
                         ^ @constant.numeric.integer
                             ^^^^^^ @keyword.storage.type
                                    ^^^^^^^^^^^^^^^^^^ @type
  int c;
  ^^^ @type.builtin
      ^ @variable.other.member
} __Data;
  ^^^^^^ @type
