--!strict
^^^^^^^^^ @keyword.directive
-- note
^^^^^^^ @comment.line
--[[ block ]]
^^^^^^^^^^^^^ @comment.block
export type Point<T> = { x: number, y: T?, [string]: any, read z: string }
^^^^^^ @keyword.storage.modifier
       ^^^^ @keyword.storage.type
            ^^^^^ @type
                 ^ @punctuation.bracket
                  ^ @type.parameter
                         ^ @variable.other.member
                            ^^^^^^ @type.builtin
                                       ^ @type.parameter
                                        ^ @operator
                                            ^^^^^^ @type.builtin
                                                          ^^^^ @keyword.storage.modifier
type F = (a: number, ...string) -> (string, number)
          ^ @variable.parameter
                     ^^^ @operator
type U = "a" | nil | Foo.Bar & typeof(x)
         ^^^ @string
             ^ @operator
               ^^^ @constant.builtin
                     ^^^ @namespace
                         ^^^ @type
                             ^ @operator
                               ^^^^^^ @keyword.operator
type function g(t) return t end
^^^^ @keyword.storage.type
     ^^^^^^^^ @keyword.function
              ^ @function
local x: number, y = 1_000, 1.5
^^^^^ @keyword
      ^ @variable
                     ^^^^^ @constant.numeric.integer
                            ^^^ @constant.numeric.float
local function add<T>(a: T, self: T, ...: any): T
               ^^^ @function
                   ^ @type.parameter
                      ^ @variable.parameter
                         ^ @type.parameter
                            ^^^^ @variable.builtin
                                     ^^^ @variable.parameter
  x += 1
    ^^ @operator
  return a + x
  ^^^^^^ @keyword.control.return
         ^ @variable.parameter
           ^ @operator
end
function M.foo(b) end
         ^ @variable
           ^^^ @function
                  ^^^ @keyword.function
function M:bar() return self.x end
           ^^^ @function.method
                        ^^^^ @variable.builtin
                             ^ @variable.other.member
local s = `hi {x} \n`
          ^^^^ @string
              ^ @punctuation.special
               ^ @variable
                ^ @punctuation.special
                  ^^ @constant.character.escape
local v = if a then b elseif c then d else e
          ^^ @keyword.control.conditional
               ^^^^ @keyword.control.conditional
                      ^^^^^^ @keyword.control.conditional
                                      ^^^^ @keyword.control.conditional
for i, v in pairs(t) do continue end
^^^ @keyword.control.repeat
         ^^ @keyword.control.repeat
            ^^^^^ @function.builtin
                     ^^ @keyword.control.repeat
                        ^^^^^^^^ @keyword.control.repeat
                                 ^^^ @keyword.control.repeat
while true do break end
^^^^^ @keyword.control.repeat
      ^^^^ @constant.builtin.boolean
              ^^^^^ @keyword.control.repeat
repeat until x :: any
^^^^^^ @keyword.control.repeat
       ^^^^^ @keyword.control.repeat
               ^^ @operator
                  ^^^ @type.builtin
string.rep("x"):upper()
^^^^^^ @namespace
       ^^^ @function.builtin
                ^^^^^ @function.method
local t = { a = 1, b = function() end }
            ^ @variable.other.member
                   ^ @function
@native
^^^^^^^ @attribute
local function n() end
game.Players:Get()
^^^^ @variable.builtin
     ^^^^^^^ @variable.other.member
if not a and b ~= MAX then elseif d then else end
   ^^^ @keyword.operator
         ^^^ @keyword.operator
               ^^ @operator
                  ^^^ @constant
                      ^^^^ @keyword.control.conditional
                           ^^^^^^ @keyword.control.conditional
                                         ^^^^ @keyword.control.conditional
                                              ^^^ @keyword.control.conditional
