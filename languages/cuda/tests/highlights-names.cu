#include <cuda_runtime.h>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^^^^^^ @string.special.path
__global__ void add(const float *a, float *b, int n) {
^^^^^^^^^^ @keyword.storage.modifier
           ^^^^ @type.builtin
                ^^^ @function
                    ^^^^^ @keyword.storage.modifier
                          ^^^^^ @type.builtin
                                ^ @operator
                                 ^ @variable.parameter
                                    ^^^^^ @type.builtin
                                          ^ @operator
                                           ^ @variable.parameter
                                              ^^^ @type.builtin
                                                  ^ @variable.parameter
  int i = blockIdx.x * blockDim.x + threadIdx.x;
  ^^^ @type.builtin
      ^ @variable
        ^ @operator
          ^^^^^^^^ @variable.builtin
                   ^ @variable.other.member
                     ^ @operator
                       ^^^^^^^^ @variable.builtin
                                ^ @variable.other.member
                                  ^ @operator
                                    ^^^^^^^^^ @variable.builtin
                                              ^ @variable.other.member
  __shared__ float3 block[256];
  ^^^^^^^^^^ @keyword.storage.modifier
             ^^^^^^ @type.builtin
                    ^^^^^ @variable
                          ^^^ @constant.numeric.integer
  if (i < n) b[i] += a[i];
  ^^ @keyword.control.conditional
      ^ @variable
        ^ @operator
          ^ @variable.parameter
             ^ @variable.parameter
               ^ @variable
                  ^^ @operator
                     ^ @variable.parameter
                       ^ @variable
}
__host__ __device__ __forceinline__ float square(float x) { return x * x; }
^^^^^^^^ @keyword.storage.modifier
         ^^^^^^^^^^ @keyword.storage.modifier
                    ^^^^^^^^^^^^^^^ @keyword.storage.modifier
                                    ^^^^^ @type.builtin
                                          ^^^^^^ @function
                                                 ^^^^^ @type.builtin
                                                       ^ @variable.parameter
                                                            ^^^^^^ @keyword.control.return
                                                                   ^ @variable.parameter
                                                                     ^ @operator
                                                                       ^ @variable.parameter
__constant__ dim3 grid(1, 2);
^^^^^^^^^^^^ @keyword.storage.modifier
             ^^^^ @type.builtin
                  ^^^^ @variable
                       ^ @constant.numeric.integer
                          ^ @constant.numeric.integer
__global__ __launch_bounds__(256) void bound();
^^^^^^^^^^ @keyword.storage.modifier
           ^^^^^^^^^^^^^^^^^ @keyword.storage.modifier
                             ^^^ @constant.numeric.integer
                                  ^^^^ @type.builtin
                                       ^^^^^ @function
template <typename T> __device__ __noinline__ T twice(T value);
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @keyword.storage.type
                   ^ @type.parameter
                      ^^^^^^^^^^ @keyword.storage.modifier
                                 ^^^^^^^^^^^^ @keyword.storage.modifier
                                              ^ @type.parameter
                                                ^^^^^ @function
                                                      ^ @type.parameter
                                                        ^^^^^ @variable.parameter
int main() {
^^^ @type.builtin
    ^^^^ @function
  add<<<blocks, 256>>>(a, b, n);
  ^^^ @function
        ^^^^^^ @variable
                ^^^ @constant.numeric.integer
                       ^ @variable
                          ^ @variable
                             ^ @variable
  cudaError_t error = cudaMalloc(&b, sizeof(float));
  ^^^^^^^^^^^ @type.builtin
              ^^^^^ @variable
                    ^ @operator
                      ^^^^^^^^^^ @function
                                 ^ @operator
                                  ^ @variable
                                     ^^^^^^ @keyword.operator
                                            ^^^^^ @type.builtin
}
