from math import sqrt
^^^^ @keyword.control.import
     ^^^^ @namespace
          ^^^^^^ @keyword.control.import
alias N = 4
^^^^^ @keyword.storage.type
      ^ @constant
@value
^ @attribute
 ^^^^^ @attribute
struct Pair[T: AnyType](Stringable):
^^^^^^ @keyword.storage.type
       ^^^^ @type
            ^ @type.parameter
               ^^^^^^^ @type.builtin
                        ^^^^^^^^^^ @type
    var first: Int
    ^^^ @keyword.storage.type
               ^^^ @type.builtin
    fn __init__(inout self, borrowed b: List[Int]) raises -> None:
    ^^ @keyword.function
       ^^^^^^^^ @constructor
                ^^^^^ @keyword.storage.modifier
                      ^^^^ @variable.builtin
                            ^^^^^^^^ @keyword.storage.modifier
                                     ^ @variable.parameter
                                        ^^^^ @type
                                                   ^^^^^^ @keyword.storage.modifier
                                                             ^^^^ @constant.builtin
        self.first = b
             ^^^^^ @variable.other.member
fn f[T: AnyType](a: T, *args) -> SIMD[DType.f32, 4]:
   ^ @function
                 ^ @variable.parameter
                    ^ @type.parameter
                        ^^^^ @variable.parameter
    var y: Int = N
        ^ @variable
                 ^ @constant
    print("a", a)
    ^^^^^ @function.builtin
               ^ @variable.parameter
    return y
    ^^^^^^ @keyword.control.return
