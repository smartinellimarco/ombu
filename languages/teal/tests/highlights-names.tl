#!/usr/bin/lua
^^^^^^^^^^^^^^ @keyword.directive
--- doc
^^^^^^^ @comment.line.documentation
local record P<T> is Q
^^^^^ @keyword
      ^^^^^^ @keyword.storage.type
             ^ @type
              ^ @punctuation.bracket
               ^ @type.parameter
                  ^^ @keyword
                     ^ @type
  x: number
  ^ @variable.other.member
     ^^^^^^ @type.builtin
  f: function(P, string): number
  ^ @function
     ^^^^^^^^ @type.builtin
  metamethod __call: function(P)
  ^^^^^^^^^^ @keyword.storage.modifier
             ^^^^^^ @function.builtin
  enum E "a" "b" end
         ^^^ @type.enum.variant
                 ^^^ @keyword.storage.type
end
^^^ @keyword.storage.type
global type M = {P}
^^^^^^ @keyword
       ^^^^ @keyword.storage.type
            ^ @type
                 ^ @type
local x <const>: P = {x = 1, "b\n%d", g = function() end}
      ^ @variable
         ^^^^^ @attribute
                      ^ @variable.other.member
                        ^ @operator
                          ^ @constant.numeric.integer
                               ^^ @constant.character.escape
                                 ^^ @string.special
                                      ^ @function
local function g<T is Q>(a: T, b?: integer, ...: any): string
      ^^^^^^^^ @keyword.function
               ^ @function
                         ^ @variable.parameter
                            ^ @type.parameter
                                ^ @operator
                                            ^^^ @variable.parameter
  if a is string and not b then return a as string elseif b then goto e end
  ^^ @keyword.control.conditional
       ^^ @keyword.operator
                 ^^^ @keyword.operator
                         ^ @variable.parameter
                           ^^^^ @keyword.control.conditional
                                ^^^^^^ @keyword.control.return
                                         ^^ @keyword.operator
                                                   ^^^^^^ @keyword.control.conditional
                                                                 ^^^^ @keyword.control
                                                                      ^ @label
                                                                        ^^^ @keyword.control.conditional
  for i = 1, #a do break end
  ^^^ @keyword.control.repeat
             ^ @operator
                ^^ @keyword.control.repeat
                   ^^^^^ @keyword.control.repeat
                         ^^^ @keyword.control.repeat
  for k in ipairs(a) do string.format(k) end
           ^^^^^^ @function.builtin
                        ^^^^^^ @namespace
                               ^^^^^^ @function.builtin
  ::e::
  ^^ @punctuation.delimiter
    ^ @label
  a:m(nil)
    ^ @function.method
      ^^^ @constant.builtin
end
^^^ @keyword.function
function P.z:w() self.a = 0x1F end
           ^ @variable.other.member
             ^ @function.method
                 ^^^^ @variable.builtin
                      ^ @variable.other.member
                          ^^^^ @constant.numeric.integer
local macroexp h(a: number): number return a end
      ^^^^^^^^ @keyword.function
               ^ @function.macro
