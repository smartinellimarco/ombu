(module definition $m (func $f))
 ^^^^^^ @keyword.storage.type
        ^^^^^^^^^^ @keyword.storage.type
                   ^^ @namespace
                       ^^^^ @keyword.function
                            ^^ @function
(module instance $i $m)
 ^^^^^^ @keyword.storage.type
        ^^^^^^^^ @keyword.storage.type
                 ^^ @namespace
                    ^^ @namespace
(assert_return (invoke $i "f" (f32.const nan:canonical)) (either (ref.null func) (i32.const 1)))
 ^^^^^^^^^^^^^ @function.builtin
                ^^^^^^ @keyword
                       ^^ @namespace
                          ^^^ @string
                               ^^^^^^^^^ @keyword.operator
                                         ^^^^^^^^^^^^^ @constant.numeric.float
                                                          ^^^^^^ @keyword
                                                                  ^^^^^^^^ @keyword.operator
                                                                           ^^^^ @type.builtin
                                                                                  ^^^^^^^^^ @keyword.operator
                                                                                            ^ @constant.numeric.integer
(assert_malformed (module quote "(func") "unclosed")
 ^^^^^^^^^^^^^^^^ @function.builtin
                   ^^^^^^ @keyword.storage.type
                          ^^^^^ @keyword.storage.type
                                ^^^^^^^ @string
                                         ^^^^^^^^^^ @string
(thread $t (shared (module $m)) (invoke "run"))
 ^^^^^^ @keyword
        ^^ @namespace
            ^^^^^^ @keyword.storage.modifier
                    ^^^^^^ @keyword.storage.type
                           ^^ @namespace
                                 ^^^^^^ @keyword
                                        ^^^^^ @string
(wait $t)
 ^^^^ @keyword
      ^^ @namespace
