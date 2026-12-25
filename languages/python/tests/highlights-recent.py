lazy import json
^^^^ @keyword.control.import
     ^^^^^^ @keyword.control.import
            ^^^^ @namespace
lazy from a import b
^^^^ @keyword.control.import
     ^^^^ @keyword.control.import
          ^ @namespace
            ^^^^^^ @keyword.control.import
                   ^ @variable
type A[T = int, *Ts = *tuple[int], **P = [str]] = list[T]
^^^^ @keyword.storage.type
     ^ @type
       ^ @type.parameter
         ^ @operator
           ^^^ @type.builtin
                ^ @operator
                 ^^ @type.parameter
                    ^ @operator
                      ^ @operator
                       ^^^^^ @type.builtin
                             ^^^ @type.builtin
                                   ^^ @operator
                                     ^ @type.parameter
                                       ^ @operator
                                          ^^^ @type.builtin
                                                ^ @operator
                                                  ^^^^ @type.builtin
                                                       ^ @type.parameter
class B[T: (int, str) = int]: pass
^^^^^ @keyword.storage.type
      ^ @type
        ^ @type.parameter
            ^^^ @type.builtin
                 ^^^ @type.builtin
                      ^ @operator
                        ^^^ @type.builtin
                              ^^^^ @keyword.control
def f[T](x: T) -> T: ...
^^^ @keyword.function
    ^ @function
      ^ @type.parameter
         ^ @variable.parameter
            ^ @type.parameter
               ^^ @operator
                  ^ @type.parameter
                     ^^^ @constant.builtin
try:
^^^ @keyword.control.exception
    pass
    ^^^^ @keyword.control
except A, B:
^^^^^^ @keyword.control.exception
       ^ @constant
          ^ @constant
    pass
    ^^^^ @keyword.control
x = [*a for a in b]
^ @variable
  ^ @operator
     ^ @operator
      ^ @variable
        ^^^ @keyword.control.repeat
            ^ @variable
              ^^ @keyword.control.repeat
                 ^ @variable
y = {**c for c in d}
^ @variable
  ^ @operator
     ^^ @operator
       ^ @variable
         ^^^ @keyword.control.repeat
             ^ @variable
               ^^ @keyword.control.repeat
                  ^ @variable
t"a {b!r:>{w}} {{c}}"
^^^^ @string
     ^ @variable
      ^^ @constant.character
         ^ @constant.character
           ^ @variable
               ^^ @constant.character.escape
                 ^ @string
                  ^^ @constant.character.escape
                    ^ @string
a[*b]
^ @variable
  ^ @operator
   ^ @variable
lazy = 1
^^^^ @variable
     ^ @operator
       ^ @constant.numeric.integer
type = 2
^^^^ @variable
     ^ @operator
       ^ @constant.numeric.integer
match = 3
^^^^^ @variable
      ^ @operator
        ^ @constant.numeric.integer
def g(x: dict[str, C]) -> list[C]: ...
^^^ @keyword.function
    ^ @function
      ^ @variable.parameter
         ^^^^ @type.builtin
              ^^^ @type.builtin
                   ^ @type
                       ^^ @operator
                          ^^^^ @type.builtin
                               ^ @type
                                   ^^^ @constant.builtin
class D[*Ts, **P](E[Ts]): ...
^^^^^ @keyword.storage.type
      ^ @type
        ^ @operator
         ^^ @type.parameter
             ^^ @operator
               ^ @type.parameter
                  ^ @constant
                    ^^ @type.parameter
                          ^^^ @constant.builtin
