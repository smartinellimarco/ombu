import std/[strutils, os], foo as bar
^^^^^^ @keyword.control.import
       ^^^ @namespace
          ^ @operator
            ^^^^^^^^ @namespace
                      ^^ @namespace
                           ^^^ @namespace
                               ^^ @keyword.control.import
                                  ^^^ @namespace
from math import sin
^^^^ @keyword.control.import
     ^^^^ @namespace
          ^^^^^^ @keyword.control.import
                 ^^^ @variable
type
^^^^ @keyword.storage.type
  Color* = enum
  ^^^^^ @type
       ^ @keyword.storage.modifier
         ^ @operator
           ^^^^ @keyword.storage.type
    red, green = 2
    ^^^ @type.enum.variant
         ^^^^^ @type.enum.variant
               ^ @operator
                 ^ @constant.numeric.integer
  Pair*[T] = ref object of RootObj
  ^^^^ @type
      ^ @keyword.storage.modifier
        ^ @type.parameter
           ^ @operator
             ^^^ @keyword.storage.modifier
                 ^^^^^^ @keyword.storage.type
                        ^^ @keyword
                           ^^^^^^^ @type
    x*, y: int
    ^ @variable.other.member
     ^ @keyword.storage.modifier
        ^ @variable.other.member
           ^^^ @type.builtin
    case kind: Color
    ^^^^ @keyword.control.conditional
         ^^^^ @variable.other.member
               ^^^^^ @type
    of red: z: float
    ^^ @keyword.control.conditional
       ^^^ @type.enum.variant
            ^ @variable.other.member
               ^^^^^ @type.builtin
    else: discard
    ^^^^ @keyword.control.conditional
          ^^^^^^^ @keyword
const limit = 10
^^^^^ @keyword.storage.type
      ^^^^^ @constant
            ^ @operator
              ^^ @constant.numeric.integer
let a = @[1]
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^ @operator
          ^ @constant.numeric.integer
var b: seq[int]
^^^ @keyword.storage.type
    ^ @variable
       ^^^ @type.builtin
           ^^^ @type.builtin
proc go*[T](a: int, b = "x"): string {.inline, raises: [].} =
^^^^ @keyword.function
     ^^ @function
       ^ @keyword.storage.modifier
         ^ @type.parameter
            ^ @variable.parameter
               ^^^ @type.builtin
                    ^ @variable.parameter
                      ^ @operator
                        ^^^ @string
                              ^^^^^^ @type.builtin
                                       ^^^^^^ @attribute
                                               ^^^^^^ @attribute
                                                            ^ @operator
  result = "a\n" & $a
  ^^^^^^ @variable.builtin
         ^ @operator
           ^^ @string
             ^^ @constant.character.escape
               ^ @string
                 ^ @operator
                   ^ @operator
                    ^ @variable.parameter
  if a > 1 and not b:
  ^^ @keyword.control.conditional
     ^ @variable.parameter
       ^ @operator
         ^ @constant.numeric.integer
           ^^^ @keyword.operator
               ^^^ @keyword.operator
                   ^ @variable.parameter
    echo "x"
    ^^^^ @function.builtin
         ^^^ @string
  for i in pairs(b): continue
  ^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
           ^^^^^ @function.builtin
                 ^ @variable.parameter
                     ^^^^^^^^ @keyword.control.repeat
  try: raise newException(ValueError, "x")
  ^^^ @keyword.control.exception
       ^^^^^ @keyword.control.exception
             ^^^^^^^^^^^^ @function.builtin
                          ^^^^^^^^^^ @type
                                      ^^^ @string
  except ValueError as e: return nil
  ^^^^^^ @keyword.control.exception
         ^^^^^^^^^^ @type
                    ^^ @keyword.operator
                       ^ @variable
                          ^^^^^^ @keyword.control.return
                                 ^^^ @constant.builtin
  let p = Pair(x: 1)
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^^ @constructor
               ^ @variable.other.member
                  ^ @constant.numeric.integer
  p.x.go(1)
  ^ @variable
    ^ @variable.other.member
      ^^ @function.method
         ^ @constant.numeric.integer
  bar(x = true)
  ^^^ @function
      ^ @variable.parameter
        ^ @operator
          ^^^^ @constant.builtin.boolean
  block outer: break outer
  ^^^^^ @keyword
        ^^^^^ @label
               ^^^^^^ @keyword.control.repeat
                     ^^^^^ @label
  fmt"{a}"
  ^^^ @function.macro
     ^ @string
       ^ @variable
         ^ @string
  cast[int](a)
  ^^^^ @keyword.operator
       ^^^ @type.builtin
            ^ @variable.parameter
template twice(x: untyped) = discard
^^^^^^^^ @keyword.function
         ^^^^^ @function.macro
               ^ @variable.parameter
                  ^^^^^^^ @type.builtin
                           ^ @operator
                             ^^^^^^^ @keyword
method draw() = discard
^^^^^^ @keyword.function
       ^^^^ @function.method
              ^ @operator
                ^^^^^^^ @keyword
# note
^^^^^^ @comment.line
## says
^^^^^^^ @comment.line.documentation
#[ note ]#
^^^^^^^^^^ @comment.block
