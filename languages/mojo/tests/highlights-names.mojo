from math import sqrt
^^^^ @keyword.control.import
     ^^^^ @namespace
          ^^^^^^ @keyword.control.import
                 ^^^^ @variable
alias N = 4
^^^^^ @keyword.storage.type
      ^ @constant
        ^ @operator
          ^ @constant.numeric.integer
@value
^^^^^^ @attribute
struct Pair[T: AnyType](Stringable):
^^^^^^ @keyword.storage.type
       ^^^^ @type
            ^ @type.parameter
               ^^^^^^^ @type.builtin
                        ^^^^^^^^^^ @type
    var first: Int
    ^^^ @keyword.storage.type
        ^^^^^ @variable.other.member
               ^^^ @type.builtin
    fn __init__(inout self, borrowed b: List[Int]) raises -> None:
    ^^ @keyword.function
       ^^^^^^^^ @constructor
                ^^^^^ @keyword.storage.modifier
                      ^^^^ @variable.builtin
                            ^^^^^^^^ @keyword.storage.modifier
                                     ^ @variable.parameter
                                        ^^^^ @type
                                             ^^^ @type.builtin
                                                   ^^^^^^ @keyword.storage.modifier
                                                          ^^ @operator
                                                             ^^^^ @constant.builtin
        self.first = b
        ^^^^ @variable.builtin
             ^^^^^ @variable.other.member
                   ^ @operator
                     ^ @variable.parameter
fn f[T: AnyType](a: T, *args) -> SIMD[DType.f32, 4]:
^^ @keyword.function
   ^ @function
     ^ @type.parameter
        ^^^^^^^ @type.builtin
                 ^ @variable.parameter
                    ^ @type.parameter
                       ^ @operator
                        ^^^^ @variable.parameter
                              ^^ @operator
                                 ^^^^ @type
                                      ^^^^^ @namespace
                                            ^^^ @type
                                                 ^ @constant.numeric.integer
    var y: Int = N
    ^^^ @keyword.storage.type
        ^ @variable
           ^^^ @type.builtin
               ^ @operator
                 ^ @constant
    print("a", a)
    ^^^^^ @function.builtin
          ^^^ @string
               ^ @variable.parameter
    return y
    ^^^^^^ @keyword.control.return
           ^ @variable
