@stable(since="1.0")
^^^^^^^ @attribute
        ^^^^^ @variable.parameter
             ^ @operator
              ^^^^^ @string
struct List[T: AnyType, //, N: Int = 1](Sized, Copyable where conforms_to(T, Copyable)):
^^^^^^ @keyword.storage.type
       ^^^^ @type
            ^ @type.parameter
               ^^^^^^^ @type.builtin
                        ^^ @operator
                            ^ @type.parameter
                               ^^^ @type.builtin
                                   ^ @operator
                                     ^ @constant.numeric.integer
                                        ^^^^^ @type
                                               ^^^^^^^^ @type
                                                        ^^^^^ @keyword
                                                              ^^^^^^^^^^^ @function
                                                                          ^ @type.parameter
                                                                             ^^^^^^^^ @type
    comptime Element[m: Bool]: Trait = ref[Self.origin] T
    ^^^^^^^^ @keyword.storage.type
             ^^^^^^^ @type
                     ^ @type.parameter
                        ^^^^ @type.builtin
                               ^^^^^ @type
                                     ^ @operator
                                       ^^^ @keyword.storage.modifier
                                           ^^^^ @type
                                                ^^^^^^ @variable.other.member
                                                        ^ @type.parameter
    var data: Pointer[T, address_space=.global]
    ^^^ @keyword.storage.type
        ^^^^ @variable.other.member
              ^^^^^^^ @type
                      ^ @type.parameter
                         ^^^^^^^^^^^^^ @variable.parameter
                                      ^ @operator
                                        ^^^^^^ @type.enum.variant

    @inline(.always)
    ^^^^^^^ @attribute
             ^^^^^^ @type.enum.variant
    def __init__(out self, deinit other: Self, *args: *Ts) raises IOError -> Int where N > 0:
    ^^^ @keyword.function
        ^^^^^^^^ @constructor
                 ^^^ @keyword.storage.modifier
                     ^^^^ @variable.builtin
                           ^^^^^^ @keyword.storage.modifier
                                  ^^^^^ @variable.parameter
                                         ^^^^ @type.builtin
                                               ^ @operator
                                                ^^^^ @variable.parameter
                                                      ^ @operator
                                                       ^^ @type
                                                           ^^^^^^ @keyword.storage.modifier
                                                                  ^^^^^^^ @type.builtin
                                                                          ^^ @operator
                                                                             ^^^ @type.builtin
                                                                                 ^^^^^ @keyword
                                                                                       ^ @type.parameter
                                                                                         ^ @operator
                                                                                           ^ @constant.numeric.integer
        comptime if N == 1:
        ^^^^^^^^ @keyword.storage.type
                 ^^ @keyword.control.conditional
                    ^ @type.parameter
                      ^^ @operator
                         ^ @constant.numeric.integer
            self.data = other.data^
            ^^^^ @variable.builtin
                 ^^^^ @variable.other.member
                      ^ @operator
                        ^^^^^ @variable.parameter
                              ^^^^ @variable.other.member
                                  ^ @operator
        elif case .some(var x) = other:
        ^^^^ @keyword.control.conditional
             ^^^^ @keyword.control.conditional
                   ^^^^ @type.enum.variant
                        ^^^ @keyword.storage.type
                            ^ @variable
                               ^ @operator
                                 ^^^^^ @variable.parameter
            raise x
            ^^^^^ @keyword.control.exception
                  ^ @variable
        comptime assert N > 0, "x"
        ^^^^^^^^ @keyword.storage.type
                 ^^^^^^ @keyword.control
                        ^ @type.parameter
                          ^ @operator
                            ^ @constant.numeric.integer
                               ^^^ @string
        var f = lambda k {imm x}: k ^ 1
        ^^^ @keyword.storage.type
            ^ @variable
              ^ @operator
                ^^^^^^ @keyword.function
                       ^ @variable.parameter
                          ^^^ @keyword.storage.modifier
                              ^ @variable
                                  ^ @variable.parameter
                                    ^ @operator
                                      ^ @constant.numeric.integer
        return {data = x^, size = 2}
        ^^^^^^ @keyword.control.return
                ^^^^ @variable.parameter
                     ^ @operator
                       ^ @variable
                        ^ @operator
                           ^^^^ @variable.parameter
                                ^ @operator
                                  ^ @constant.numeric.integer

    def map[F: def(T, mut Int) thin -> T](ref self) -> ref[self] T:
    ^^^ @keyword.function
        ^^^ @function.method
            ^ @type.parameter
               ^^^ @keyword.function
                   ^ @type.parameter
                      ^^^ @keyword.storage.modifier
                          ^^^ @type.builtin
                               ^^^^ @keyword.storage.modifier
                                    ^^ @operator
                                       ^ @type.parameter
                                          ^^^ @keyword.storage.modifier
                                              ^^^^ @variable.builtin
                                                    ^^ @operator
                                                       ^^^ @keyword.storage.modifier
                                                           ^^^^ @variable.builtin
                                                                 ^ @type.parameter
        pass
        ^^^^ @keyword.control

enum Kind:
^^^^ @keyword.storage.type
     ^^^^ @type
    case other(Int)
    ^^^^ @keyword.control.conditional
         ^^^^^ @type.enum.variant
               ^^^ @type.builtin
