KERNEL_FQ KERNEL_FA void run(GLOBAL_AS const u32 *a, __local float4 *b) {
^^^^^^^^^ @attribute
          ^^^^^^^^^ @attribute
                    ^^^^ @type.builtin
                         ^^^ @function
                             ^^^^^^^^^ @attribute
                                       ^^^^^ @keyword.storage.modifier
                                             ^^^ @type
                                                 ^ @operator
                                                  ^ @variable.parameter
                                                     ^^^^^^^ @keyword.storage.modifier
                                                             ^^^^^^ @type.builtin
                                                                    ^ @operator
                                                                     ^ @variable.parameter
  PRIVATE_AS u32 (*c)[2] = (PRIVATE_AS u32 (*)[2]) a;
  ^^^^^^^^^^ @attribute
             ^^^ @type
                  ^ @operator
                   ^ @variable
                      ^ @constant.numeric.integer
                         ^ @operator
                            ^^^^^^^^^^ @attribute
                                       ^^^ @type
                                            ^ @operator
                                               ^ @constant.numeric.integer
                                                   ^ @variable.parameter
  DECLSPEC u32x d = make_u32x(a[0]);
  ^^^^^^^^ @attribute
           ^^^^ @type
                ^ @variable
                  ^ @operator
                    ^^^^^^^^^ @function
                              ^ @variable.parameter
                                ^ @constant.numeric.integer
#ifdef REAL
^^^^^^ @keyword.directive
       ^^^^ @constant
  barrier(CLK_LOCAL_MEM_FENCE);
  ^^^^^^^ @function
          ^^^^^^^^^^^^^^^^^^^ @constant
#endif
^^^^^^ @keyword.directive
}

DECLSPEC void twice(PRIVATE_AS u32 *a) {
^^^^^^^^ @attribute
         ^^^^ @type.builtin
              ^^^^^ @function
                    ^^^^^^^^^^ @attribute
                               ^^^ @type
                                   ^ @operator
                                    ^ @variable.parameter
}
