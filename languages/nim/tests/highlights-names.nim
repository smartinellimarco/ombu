import std/[strutils, os], foo as bar
^^^^^^ @keyword.control.import
       ^^^ @namespace
            ^^^^^^^^ @namespace
                               ^^ @keyword.control.import
                                  ^^^ @namespace
from math import sin
^^^^ @keyword.control.import
     ^^^^ @namespace
          ^^^^^^ @keyword.control.import
type
^^^^ @keyword.storage.type
  Color* = enum
  ^^^^^ @type
       ^ @keyword.storage.modifier
           ^^^^ @keyword.storage.type
    red, green = 2
    ^^^ @type.enum.variant
                 ^ @constant.numeric.integer
  Pair*[T] = ref object of RootObj
  ^^^^ @type
        ^ @type.parameter
             ^^^ @keyword.storage.modifier
                 ^^^^^^ @keyword.storage.type
                        ^^ @keyword
                           ^^^^^^^ @type
    x*, y: int
    ^ @variable.other.member
           ^^^ @type.builtin
    case kind: Color
    ^^^^ @keyword.control.conditional
         ^^^^ @variable.other.member
               ^^^^^ @type
    of red: z: float
    ^^ @keyword.control.conditional
       ^^^ @type.enum.variant
               ^^^^^ @type.builtin
    else: discard
    ^^^^ @keyword.control.conditional
          ^^^^^^^ @keyword
const limit = 10
^^^^^ @keyword.storage.type
      ^^^^^ @constant
let a = @[1]
^^^ @keyword.storage.type
    ^ @variable
        ^ @operator
var b: seq[int]
^^^ @keyword.storage.type
       ^^^ @type.builtin
           ^^^ @type.builtin
proc go*[T](a: int, b = "x"): string {.inline, raises: [].} =
^^^^ @keyword.function
     ^^ @function
         ^ @type.parameter
            ^ @variable.parameter
                              ^^^^^^ @type.builtin
                                     ^^ @punctuation.bracket
                                       ^^^^^^ @attribute
                                               ^^^^^^ @attribute
                                                          ^ @punctuation.bracket
  result = "a\n" & $a
  ^^^^^^ @variable.builtin
             ^^ @constant.character.escape
                 ^ @operator
                    ^ @variable.parameter
  if a > 1 and not b:
  ^^ @keyword.control.conditional
           ^^^ @keyword.operator
               ^^^ @keyword.operator
    echo "x"
    ^^^^ @function.builtin
  for i in pairs(b): continue
  ^^^ @keyword.control.repeat
        ^^ @keyword.control.repeat
           ^^^^^ @function.builtin
                     ^^^^^^^^ @keyword.control.repeat
  try: raise newException(ValueError, "x")
  ^^^ @keyword.control.exception
       ^^^^^ @keyword.control.exception
             ^^^^^^^^^^^^ @function.builtin
                          ^^^^^^^^^^ @type
  except ValueError as e: return nil
  ^^^^^^ @keyword.control.exception
         ^^^^^^^^^^ @type
                    ^^ @keyword.operator
                       ^ @variable
                          ^^^^^^ @keyword.control.return
                                 ^^^ @constant.builtin
  let p = Pair(x: 1)
          ^^^^ @constructor
               ^ @variable.other.member
  p.x.go(1)
    ^ @variable.other.member
      ^^ @function.method
  bar(x = true)
      ^ @variable.parameter
          ^^^^ @constant.builtin.boolean
  block outer: break outer
  ^^^^^ @keyword
        ^^^^^ @label
               ^^^^^ @keyword.control.repeat
                     ^^^^^ @label
  fmt"{a}"
  ^^^ @function.macro
     ^^^^^ @string
  cast[int](a)
  ^^^^ @keyword.operator
       ^^^ @type.builtin
template twice(x: untyped) = discard
^^^^^^^^ @keyword.function
         ^^^^^ @function.macro
                  ^^^^^^^ @type.builtin
method draw() = discard
^^^^^^ @keyword.function
       ^^^^ @function.method
# note
^^^^^^ @comment.line
## says
^^^^^^^ @comment.line.documentation
#[ note ]#
^^^^^^^^^^ @comment.block
