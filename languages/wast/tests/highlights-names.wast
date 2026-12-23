(module (func (export "a") (result i32) i32.const 1))
 ^^^^^^ @keyword.storage.type
         ^^^^ @keyword.function
               ^^^^^^ @keyword.control.import
(assert_return (invoke "a") (i32.const 1))
 ^^^^^^^^^^^^^ @function.builtin
                ^^^^^^ @keyword
                       ^^^ @string
                             ^^^^^^^^^ @keyword.operator
(assert_trap (invoke "b" (f32.const nan)) "msg")
 ^^^^^^^^^^^ @function.builtin
                                    ^^^ @constant.numeric.float
(register "x")
 ^^^^^^^^ @keyword
