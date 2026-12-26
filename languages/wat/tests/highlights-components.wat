(component $a
 ^^^^^^^^^ @keyword.storage.type
           ^^ @namespace
  (core module $b
   ^^^^ @keyword.storage.type
        ^^^^^^ @keyword.storage.type
               ^^ @namespace
    (memory (export "c") 1)
     ^^^^^^ @keyword.storage.type
             ^^^^^^ @keyword.control.import
                    ^^^ @string
                         ^ @constant.numeric.integer
  )
  (core instance $d (instantiate $b (with "e" (instance (export "f" (func $g))))))
   ^^^^ @keyword.storage.type
        ^^^^^^^^ @keyword.storage.type
                 ^^ @namespace
                     ^^^^^^^^^^^ @keyword.storage.type
                                 ^^ @namespace
                                     ^^^^ @keyword.storage.type
                                          ^^^ @string
                                               ^^^^^^^^ @keyword.storage.type
                                                         ^^^^^^ @keyword.control.import
                                                                ^^^ @string
                                                                     ^^^^ @keyword.function
                                                                          ^^ @function
  (alias core export $d "c" (core memory $h))
   ^^^^^ @keyword.storage.type
         ^^^^ @keyword.storage.type
              ^^^^^^ @keyword.control.import
                     ^^ @namespace
                        ^^^ @string
                             ^^^^ @keyword.storage.type
                                  ^^^^^^ @keyword.storage.type
                                         ^^ @variable
  (type $i (resource (rep i32) (dtor (func $d "j"))))
   ^^^^ @keyword.storage.type
        ^^ @type
            ^^^^^^^^ @type.builtin
                      ^^^ @keyword
                          ^^^ @type.builtin
                                ^^^^ @keyword
                                      ^^^^ @keyword.function
                                           ^^ @namespace
                                              ^^^ @string
  (type $k (record (field "l" u8) (field "m" (list $i))))
   ^^^^ @keyword.storage.type
        ^^ @type
            ^^^^^^ @type.builtin
                    ^^^^^ @keyword.storage.type
                          ^^^ @string
                              ^^ @type.builtin
                                   ^^^^^ @keyword.storage.type
                                         ^^^ @string
                                              ^^^^ @type.builtin
                                                   ^^ @type
  (type $n (variant (case "o") (case "p" (result string (error u32)))))
   ^^^^ @keyword.storage.type
        ^^ @type
            ^^^^^^^ @type.builtin
                     ^^^^ @keyword.storage.type
                          ^^^ @string
                                ^^^^ @keyword.storage.type
                                     ^^^ @string
                                          ^^^^^^ @type.builtin
                                                 ^^^^^^ @type.builtin
                                                         ^^^^^ @keyword.storage.type
                                                               ^^^ @type.builtin
  (import "q" (type $r (sub resource)))
   ^^^^^^ @keyword.control.import
          ^^^ @string
               ^^^^ @keyword.storage.type
                    ^^ @type
                        ^^^ @keyword.storage.type
                            ^^^^^^^^ @type.builtin
  (import "s:t/u" (instance $v
   ^^^^^^ @keyword.control.import
          ^^^^^^^ @string
                   ^^^^^^^^ @keyword.storage.type
                            ^^ @namespace
    (export "w" (func (param "x" (borrow $r)) (result bool)))
     ^^^^^^ @keyword.control.import
            ^^^ @string
                 ^^^^ @keyword.function
                       ^^^^^ @keyword.function
                             ^^^ @string
                                  ^^^^^^ @type.builtin
                                         ^^ @type
                                               ^^^^^^ @keyword.function
                                                      ^^^^ @type.builtin
  ))
  (core func $y (canon lower (func $v "w") (memory $h) string-encoding=utf8))
   ^^^^ @keyword.storage.type
        ^^^^ @keyword.function
             ^^ @function
                 ^^^^^ @keyword.storage.type
                       ^^^^^ @function.builtin
                              ^^^^ @keyword.function
                                   ^^ @namespace
                                      ^^^ @string
                                            ^^^^^^ @keyword.storage.type
                                                   ^^ @variable
                                                       ^^^^^^^^^^^^^^^ @variable.parameter
                                                                      ^ @operator
                                                                       ^^^^ @constant
  (func $z (export "a1") async (param "b1" $k) (result (own $i))
   ^^^^ @keyword.function
        ^^ @function
            ^^^^^^ @keyword.control.import
                   ^^^^ @string
                         ^^^^^ @keyword.storage.modifier
                                ^^^^^ @keyword.function
                                      ^^^^ @string
                                           ^^ @type
                                                ^^^^^^ @keyword.function
                                                        ^^^ @type.builtin
                                                            ^^ @type
    (canon lift (core func $d "f") (realloc (func $d "c1")) async (callback (func $d "d1")))
     ^^^^^ @keyword.storage.type
           ^^^^ @function.builtin
                 ^^^^ @keyword.storage.type
                      ^^^^ @keyword.function
                           ^^ @namespace
                              ^^^ @string
                                    ^^^^^^^ @variable.parameter
                                             ^^^^ @keyword.function
                                                  ^^ @namespace
                                                     ^^^^ @string
                                                            ^^^^^ @keyword.storage.modifier
                                                                   ^^^^^^^^ @variable.parameter
                                                                             ^^^^ @keyword.function
                                                                                  ^^ @namespace
                                                                                     ^^^^ @string
  )
  (core func $e1 (canon stream.cancel-read $n async))
   ^^^^ @keyword.storage.type
        ^^^^ @keyword.function
             ^^^ @function
                  ^^^^^ @keyword.storage.type
                        ^^^^^^^^^^^^^^^^^^ @function.builtin
                                           ^^ @type
                                              ^^^^^ @keyword.storage.modifier
  (value $f1 u32 1)
   ^^^^^ @keyword.storage.type
         ^^^ @variable
             ^^^ @type.builtin
                 ^ @constant.numeric.integer
  (export $g1 "h1" (func $z) (func (param "i1" $k)))
   ^^^^^^ @keyword.control.import
          ^^^ @variable
              ^^^^ @string
                    ^^^^ @keyword.function
                         ^^ @function
                              ^^^^ @keyword.function
                                    ^^^^^ @keyword.function
                                          ^^^^ @string
                                               ^^ @type
)
