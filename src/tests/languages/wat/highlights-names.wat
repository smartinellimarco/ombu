;; c
^^^^ @comment.line
(; b ;)
^^^^^^^ @comment.block
(module $m
^ @punctuation.bracket
 ^^^^^^ @keyword.storage.type
        ^^ @namespace
  (type $t (func (param i32) (result i32)))
   ^^^^ @keyword.storage.type
        ^^ @type
            ^^^^ @keyword.function
                  ^^^^^ @keyword.function
                        ^^^ @type.builtin
                              ^^^^^^ @keyword.function
  (import "env" "mem" (memory 1))
   ^^^^^^ @keyword.control.import
          ^^^^^ @string
                       ^^^^^^ @keyword.storage.type
                              ^ @constant.numeric.integer
  (global $g (mut i32) (i32.const 0))
   ^^^^^^ @keyword.storage.type
          ^^ @variable
              ^^^ @keyword.storage.modifier
                        ^^^^^^^^^ @keyword.operator
  (func $f (export "f") (param $x i32) (local $l i64)
   ^^^^ @keyword.function
        ^^ @function
            ^^^^^^ @keyword.control.import
                               ^^ @variable.parameter
                                        ^^^^^ @keyword.storage.type
                                              ^^ @variable
                                                 ^^^ @type.builtin
    local.get $x
    ^^^^^^^^^ @keyword.operator
              ^^ @variable.parameter
    (i32.add (local.get $l) (i32.const 0x1F))
     ^^^^^^^ @keyword.operator
                                       ^^^^ @constant.numeric.integer
    block $b
    ^^^^^ @keyword.control
          ^^ @label
      br_if $b
      ^^^^^ @keyword.operator
            ^^ @label
      loop $c br $c end
      ^^^^ @keyword.control.repeat
           ^^ @label
                    ^^^ @keyword.control.repeat
    end
    ^^^ @keyword.control
    if (result i32) i32.const 1 else f64.const 1.5e3 end
    ^^ @keyword.control.conditional
        ^^^^^^ @keyword.function
                                ^^^^ @keyword.control.conditional
                                     ^^^^^^^^^ @keyword.operator
                                               ^^^^^ @constant.numeric.float
                                                     ^^^ @keyword.control.conditional
    call $f
    ^^^^ @keyword.operator
         ^^ @function
    i32.load offset=4
    ^^^^^^^^ @keyword.operator
             ^^^^^^ @variable.parameter
                   ^ @operator
                    ^ @constant.numeric.integer
  )
  (data (i32.const 0) "a\0a")
                        ^^^ @constant.character.escape
  (start $f)
   ^^^^^ @keyword.storage.type
         ^^ @function
)
