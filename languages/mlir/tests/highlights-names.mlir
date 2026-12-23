// The store
^^^^^^^^^^^^ @comment.line
#map = affine_map<(d0, d1)[s0] -> (d0 * 2 + s0, d1)>
^^^^ @attribute
     ^ @operator
       ^^^^^^^^^^ @function.builtin
                   ^^ @variable.parameter
                       ^^ @variable.parameter
                           ^^ @variable.parameter
                               ^^ @operator
                                   ^^ @variable.parameter
                                      ^ @operator
                                        ^ @constant.numeric.integer
                                          ^ @operator
                                            ^^ @variable.parameter
                                                ^^ @variable.parameter
!item = !llvm.struct<(i32, ptr)>
^^^^^ @type
      ^ @operator
        ^^^^^^^^^^^^ @type
                      ^^^ @type.builtin
                           ^^^ @type.builtin

module @store attributes {gpu.container_module, version = 2 : i64} {
^^^^^^ @keyword
       ^^^^^^ @namespace
              ^^^^^^^^^^ @keyword
                          ^^^^^^^^^^^^^^^^^^^^ @attribute
                                                ^^^^^^^ @attribute
                                                        ^ @operator
                                                          ^ @constant.numeric.integer
                                                              ^^^ @type.builtin
  memref.global "private" constant @table : memref<2x?xf32> = dense<[1.0, -2.5e-3]>
  ^^^^^^^^^^^^^ @keyword
                ^^^^^^^^^ @string
                          ^^^^^^^^ @keyword
                                   ^^^^^^ @constant
                                            ^^^^^^ @type.builtin
                                                   ^^^^ @constant.numeric.integer
                                                       ^^^ @type.builtin
                                                            ^ @operator
                                                              ^^^^^ @function.builtin
                                                                     ^^^ @constant.numeric.float
                                                                          ^ @operator
                                                                           ^^^^^^ @constant.numeric.float

  func.func private @show(%arg0: i32 {llvm.noalias}) -> ()
  ^^^^^^^^^ @keyword
            ^^^^^^^ @keyword.storage.modifier
                    ^^^^^ @function
                          ^^^^^ @variable.parameter
                                 ^^^ @type.builtin
                                      ^^^^^^^^^^^^ @attribute
                                                     ^^ @operator

  func.func @count(%items: tensor<4x?xf32, #layout>, %n: index) -> (f32, !item) attributes {inline = true} {
  ^^^^^^^^^ @keyword
            ^^^^^^ @function
                   ^^^^^^ @variable.parameter
                           ^^^^^^ @type.builtin
                                  ^^^^ @constant.numeric.integer
                                      ^^^ @type.builtin
                                           ^^^^^^^ @attribute
                                                     ^^ @variable.parameter
                                                         ^^^^^ @type.builtin
                                                                ^^ @operator
                                                                    ^^^ @type.builtin
                                                                         ^^^^^ @type
                                                                                ^^^^^^^^^^ @keyword
                                                                                            ^^^^^^ @attribute
                                                                                                   ^ @operator
                                                                                                     ^^^^ @constant.builtin.boolean
    %zero = arith.constant 0.0 : f32
    ^^^^^ @variable
          ^ @operator
            ^^^^^^^^^^^^^^ @function.builtin
                           ^^^ @constant.numeric.float
                                 ^^^ @type.builtin
    %sum:2 = scf.for %i = %zero to %n step %one iter_args(%acc = %zero) -> (f32) {
    ^^^^ @variable
         ^ @constant.numeric.integer
           ^ @operator
             ^^^^^^^ @keyword.control
                     ^^ @variable
                        ^ @operator
                          ^^^^^ @variable
                                ^^ @keyword
                                   ^^ @variable.parameter
                                      ^^^^ @keyword
                                           ^^^^ @variable
                                                ^^^^^^^^^ @keyword
                                                          ^^^^ @variable
                                                               ^ @operator
                                                                 ^^^^^ @variable
                                                                        ^^ @operator
                                                                            ^^^ @type.builtin
      %next = arith.addf %acc, %zero fastmath<fast> : f32
      ^^^^^ @variable
            ^ @operator
              ^^^^^^^^^^ @function.builtin
                         ^^^^ @variable
                               ^^^^^ @variable
                                     ^^^^^^^^ @keyword
                                              ^^^^ @constant.builtin
                                                      ^^^ @type.builtin
      scf.yield %next : f32
      ^^^^^^^^^ @keyword.control.return
                ^^^^^ @variable
                        ^^^ @type.builtin
    }
    %found = scf.if %full -> i1 {
    ^^^^^^ @variable
           ^ @operator
             ^^^^^^ @keyword.control
                    ^^^^^ @variable
                          ^^ @operator
                             ^^ @type.builtin
      scf.yield %items : i1
      ^^^^^^^^^ @keyword.control.return
                ^^^^^^ @variable.parameter
                         ^^ @type.builtin
    } else {
      ^^^^ @keyword.control
      scf.yield %n : i1
      ^^^^^^^^^ @keyword.control.return
                ^^ @variable.parameter
                     ^^ @type.builtin
    }
    "store.show"(%sum#1) <{size = 0x1F : ui8}> ({
    ^^^^^^^^^^^^ @function.builtin
                 ^^^^ @variable
                           ^^^^ @attribute
                                ^ @operator
                                  ^^^^ @constant.numeric.integer
                                         ^^^ @type.builtin
    ^bb0(%in: vector<[4]xi32>):
    ^^^^ @label
         ^^^ @variable.parameter
              ^^^^^^ @type.builtin
                     ^^^^ @constant.numeric.integer
                         ^^^ @type.builtin
      "store.done"() : () -> ()
      ^^^^^^^^^^^^ @function.builtin
                          ^^ @operator
    }) {name = "a\n"} : (f32) -> ()
        ^^^^ @attribute
             ^ @operator
               ^^ @string
                 ^^ @constant.character.escape
                   ^ @string
                         ^^^ @type.builtin
                              ^^ @operator
    func.call @store::@show(%n) : (index) -> ()
    ^^^^^^^^^ @function.builtin
              ^^^^^^ @namespace
                      ^^^^^ @function
                            ^^ @variable.parameter
                                   ^^^^^ @type.builtin
                                          ^^ @operator
    cf.cond_br %full, ^exit(%n : index), ^bb2
    ^^^^^^^^^^ @keyword.control
               ^^^^^ @variable
                      ^^^^^ @label
                            ^^ @variable.parameter
                                 ^^^^^ @type.builtin
                                         ^^^^ @label
  ^exit(%left: index):
  ^^^^^ @label
        ^^^^^ @variable.parameter
               ^^^^^ @type.builtin
    linalg.generic {indexing_maps = [#map], iterator_types = ["parallel"]} ins(%items : memref<*xf16>)
    ^^^^^^^^^^^^^^ @function.builtin
                    ^^^^^^^^^^^^^ @attribute
                                  ^ @operator
                                     ^^^^ @attribute
                                            ^^^^^^^^^^^^^^ @attribute
                                                           ^ @operator
                                                              ^^^^^^^^^^ @string
                                                                           ^^^ @keyword
                                                                               ^^^^^^ @variable.parameter
                                                                                        ^^^^^^ @type.builtin
                                                                                               ^^ @constant.numeric.integer
                                                                                                 ^^^ @type.builtin
    omp.parallel <- num_threads(%n : index) overflow<nsw>
    ^^^^^^^^^^^^ @function.builtin
                 ^^^ @operator
                    ^^^^^^^^^^^ @keyword
                                ^^ @variable.parameter
                                     ^^^^^ @type.builtin
                                            ^^^^^^^^ @keyword
                                                     ^^^ @constant.builtin
    return %zero, unit : f32, !item
    ^^^^^^ @keyword.control.return
           ^^^^^ @variable
                  ^^^^ @constant.builtin
                         ^^^ @type.builtin
                              ^^^^^ @type
  } loc("a.mlir":10:8)
    ^^^ @keyword
        ^^^^^^^^ @string
                 ^^ @constant.numeric.integer
                    ^ @constant.numeric.integer
}

{-#
  dialect_resources: {
  ^^^^^^^^^^^^^^^^^ @attribute
    builtin: {
    ^^^^^^^ @attribute
      blob: "0x08000000"
      ^^^^ @attribute
            ^^^^^^^^^^^^ @string
    }
  }
#-}
