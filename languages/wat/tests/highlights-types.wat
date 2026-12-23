(module $gc
 ^^^^^^ @keyword.storage.type
        ^^^ @namespace
  (rec
   ^^^ @keyword.storage.type
    (type $point (sub final $base (struct (field $x (mut i32)) (field i8))))
     ^^^^ @keyword.storage.type
          ^^^^^^ @type
                  ^^^ @keyword.storage.type
                      ^^^^^ @keyword.storage.modifier
                            ^^^^^ @type
                                   ^^^^^^ @type.builtin
                                           ^^^^^ @keyword.storage.type
                                                 ^^ @variable.other.member
                                                     ^^^ @keyword.storage.modifier
                                                         ^^^ @type.builtin
                                                                ^^^^^ @keyword.storage.type
                                                                      ^^ @type.builtin
    (type $list (array (ref null $point)))
     ^^^^ @keyword.storage.type
          ^^^^^ @type
                 ^^^^^ @type.builtin
                        ^^^ @type.builtin
                            ^^^^ @keyword.storage.modifier
                                 ^^^^^^ @type
  )
  (tag $oops (param i32))
   ^^^ @keyword.storage.type
       ^^^^^ @variable
              ^^^^^ @keyword.function
                    ^^^ @type.builtin
  (memory (export "mem") i64 1 2 shared)
   ^^^^^^ @keyword.storage.type
           ^^^^^^ @keyword.control.import
                  ^^^^^ @string
                         ^^^ @type.builtin
                             ^ @constant.numeric.integer
                               ^ @constant.numeric.integer
                                 ^^^^^^ @keyword.storage.modifier
  (table $t 1 funcref (elem $f))
   ^^^^^ @keyword.storage.type
         ^^ @variable
            ^ @constant.numeric.integer
              ^^^^^^^ @type.builtin
                       ^^^^ @keyword.storage.type
                            ^^ @variable
  (func $f (type $sig) (param $p (ref $point)) (result anyref)
   ^^^^ @keyword.function
        ^^ @function
            ^^^^ @keyword.storage.type
                 ^^^^ @type
                        ^^^^^ @keyword.function
                              ^^ @variable.parameter
                                  ^^^ @type.builtin
                                      ^^^^^^ @type
                                                ^^^^^^ @keyword.function
                                                       ^^^^^^ @type.builtin
    (struct.get $point $x (local.get $p))
     ^^^^^^^^^^ @keyword.operator
                ^^^^^^ @type
                       ^^ @variable.other.member
                           ^^^^^^^^^ @keyword.operator
                                     ^^ @variable.parameter
    ref.null func
    ^^^^^^^^ @keyword.operator
             ^^^^ @type.builtin
    call_ref $sig
    ^^^^^^^^ @keyword.operator
             ^^^^ @type
    v128.const i32x4 1 2 3 4
    ^^^^^^^^^^ @keyword.operator
               ^^^^^ @type.builtin
                     ^ @constant.numeric.integer
                       ^ @constant.numeric.integer
                         ^ @constant.numeric.integer
                           ^ @constant.numeric.integer
    (try_table $l (catch $oops $l) (catch_all $l) (throw $oops))
     ^^^^^^^^^ @keyword.control.exception
               ^^ @label
                   ^^^^^ @keyword.control.exception
                         ^^^^^ @label
                               ^^ @label
                                    ^^^^^^^^^ @keyword.control.exception
                                              ^^ @label
                                                   ^^^^^ @keyword.operator
                                                         ^^^^^ @variable
    f64.const -0x1.8p+3
    ^^^^^^^^^ @keyword.operator
              ^^^^^^^^^ @constant.numeric.float
    (if (local.get 0) (then nop) (else unreachable))
     ^^ @keyword.control.conditional
         ^^^^^^^^^ @keyword.operator
                   ^ @constant.numeric.integer
                       ^^^^ @keyword.control.conditional
                            ^^^ @keyword.operator
                                  ^^^^ @keyword.control.conditional
                                       ^^^^^^^^^^^ @keyword.operator
    br_table $l 0
    ^^^^^^^^ @keyword.operator
             ^^ @label
                ^ @constant.numeric.integer
    global.set $"a b"
    ^^^^^^^^^^ @keyword.operator
               ^ @variable
                ^^^^^ @string
  )
  (@custom "note" (before first) "x")
    ^^^^^^^ @attribute
           ^^^^^^ @string
                   ^^^^^^^^^^^^ @attribute
                                 ^^^ @string
  (elem declare func $f)
   ^^^^ @keyword.storage.type
        ^^^^^^^ @keyword.storage.type
                ^^^^ @keyword.function
                     ^^ @function
)
