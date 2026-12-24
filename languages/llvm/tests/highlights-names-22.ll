/* since 2025 */
^^^^^^^^^^^^^^^^ @comment.line
@a = global float 0x1.0p-32
^^ @variable
   ^ @operator
     ^^^^^^ @keyword.storage.type
            ^^^^^ @type.builtin
                  ^^^^^^^^^ @constant.numeric.float
@b = constant ptr ptrauth (ptr @c, i32 0, i64 1)
^^ @variable
   ^ @operator
     ^^^^^^^^ @keyword.storage.type
              ^^^ @type.builtin
                  ^^^^^^^ @keyword.operator
                           ^^^ @type.builtin
                               ^^ @variable
                                   ^^^ @type.builtin
                                       ^ @constant.numeric.integer
                                          ^^^ @type.builtin
                                              ^ @constant.numeric.integer

define m68k_rtdcc i32 @c(ptr noalias captures(none) initializes((0, 4)) %d, i32 range(i32 0, 8) %e, target("a.b", 0) %f) presplitcoroutine denormal_fpenv(ieee, float: preservesign) {
^^^^^^ @keyword.function
       ^^^^^^^^^^ @keyword.storage.modifier
                  ^^^ @type.builtin
                      ^^ @function
                         ^^^ @type.builtin
                             ^^^^^^^ @attribute
                                     ^^^^^^^^ @attribute
                                              ^^^^ @attribute
                                                    ^^^^^^^^^^^ @attribute
                                                                 ^ @constant.numeric.integer
                                                                    ^ @constant.numeric.integer
                                                                        ^^ @variable.parameter
                                                                            ^^^ @type.builtin
                                                                                ^^^^^ @attribute
                                                                                      ^^^ @type.builtin
                                                                                          ^ @constant.numeric.integer
                                                                                             ^ @constant.numeric.integer
                                                                                                ^^ @variable.parameter
                                                                                                    ^^^^^^ @keyword.directive
                                                                                                           ^^^^^ @string
                                                                                                                  ^ @constant.numeric.integer
                                                                                                                     ^^ @variable.parameter
                                                                                                                         ^^^^^^^^^^^^^^^^^ @attribute
                                                                                                                                           ^^^^^^^^^^^^^^ @attribute
                                                                                                                                                          ^^^^ @attribute
                                                                                                                                                                ^^^^^ @type.builtin
                                                                                                                                                                       ^^^^^^^^^^^^ @attribute
  #dbg_value(i32 %e, !1, !DIExpression(), !2)
  ^^^^^^^^^^ @keyword.operator
             ^^^ @type.builtin
                 ^^ @variable.parameter
                     ^^ @label
                         ^^^^^^^^^^^^^ @type
                                          ^^ @label
  %1 = getelementptr inbounds nuw i8, ptr %d, i64 4
  ^^ @variable
     ^ @operator
       ^^^^^^^^^^^^^ @keyword.operator
                     ^^^^^^^^ @keyword.storage.modifier
                              ^^^ @keyword.storage.modifier
                                  ^^ @type.builtin
                                      ^^^ @type.builtin
                                          ^^ @variable.parameter
                                              ^^^ @type.builtin
                                                  ^ @constant.numeric.integer
  %2 = load atomic i32, ptr %1 syncscope("one-as") monotonic, align 4
  ^^ @variable
     ^ @operator
       ^^^^ @keyword.operator
            ^^^^^^ @keyword.storage.modifier
                   ^^^ @type.builtin
                        ^^^ @type.builtin
                            ^^ @variable
                               ^^^^^^^^^ @keyword.storage.modifier
                                         ^^^^^^^^ @string
                                                   ^^^^^^^^^ @keyword.storage.modifier
                                                              ^^^^^ @keyword.storage.modifier
                                                                    ^ @constant.numeric.integer
  %3 = icmp samesign ult i32 %2, %e
  ^^ @variable
     ^ @operator
       ^^^^ @keyword.operator
            ^^^^^^^^ @keyword.storage.modifier
                     ^^^ @keyword.storage.modifier
                         ^^^ @type.builtin
                             ^^ @variable
                                 ^^ @variable.parameter
  %4 = add <2 x i32> %3, splat (i32 1)
  ^^ @variable
     ^ @operator
       ^^^ @keyword.operator
            ^ @constant.numeric.integer
              ^ @operator
                ^^^ @type.builtin
                     ^^ @variable
                         ^^^^^ @keyword.operator
                                ^^^ @type.builtin
                                    ^ @constant.numeric.integer
  %5 = atomicrmw uinc_wrap ptr %d, i32 %e seq_cst
  ^^ @variable
     ^ @operator
       ^^^^^^^^^ @keyword.operator
                 ^^^^^^^^^ @keyword.operator
                           ^^^ @type.builtin
                               ^^ @variable.parameter
                                   ^^^ @type.builtin
                                       ^^ @variable.parameter
                                          ^^^^^^^ @keyword.storage.modifier
  ret i32 %2
  ^^^ @keyword.control.return
      ^^^ @type.builtin
          ^^ @variable
}
