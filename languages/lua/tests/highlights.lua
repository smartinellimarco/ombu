#!/usr/bin/env lua
--- Adds two numbers.
^ @comment.line.documentation
---@param a number
^ @comment.line.documentation
-- plain
^ @comment.line
--[[ a block ]]
^ @comment.block
local M = {}
^ @keyword
      ^ @variable
        ^ @operator
          ^ @punctuation.bracket
local MAX, half = 10, 0.5
      ^ @constant
           ^ @variable
                  ^ @constant.numeric.integer
                      ^ @constant.numeric.float
local hex, exp, hexfloat = 0xE, 1e3, 0x1p4
                           ^ @constant.numeric.integer
                                ^ @constant.numeric.float
                                     ^ @constant.numeric.float
local file <close> = io.open('x\n', "r")
            ^ @attribute
                     ^ @namespace
                        ^ @function
                               ^ @constant.character.escape
N, nop = 42, function() end
^ @variable
   ^ @function
function M.add(a, b, ...)
   ^ @keyword.function
         ^ @variable
           ^ @function
               ^ @variable.parameter
                     ^ @variable.parameter
    local sum = a + b
                ^ @variable.parameter
                  ^ @operator
    M.a = a
        ^ @operator
      ^ @variable.other.member
          ^ @variable.parameter
    return sum, MAX
       ^ @keyword.control.return
           ^ @variable
                ^ @constant
end
function M:grow(self_)
           ^ @function.method
    self.size = self:next(#self_)
    ^ @variable.builtin
         ^ @variable.other.member
                     ^ @function.method
                          ^ @operator
                           ^ @variable.parameter
end
local run = function() end
      ^ @function
run()
^ @function
pcall(print, run)
^ @function.builtin
      ^ @function.builtin
             ^ @function
local print = 1
local shadow = print
               ^ @variable
local t = { print = print, go = function() end, [1] = nil }
            ^ @variable.other.member
                           ^ @function
                                                      ^ @constant.builtin
for i = 1, 10 do
^ @keyword.control.repeat
    ^ @variable
              ^ @keyword.control.repeat
    if i == 5 then goto done elseif not i then break else end
    ^ @keyword.control.conditional
         ^ @operator
              ^ @keyword.control.conditional
                   ^ @keyword.control
                        ^ @label
                             ^ @keyword.control.conditional
                                    ^ @keyword.operator
                                               ^ @keyword.control.repeat
                                                     ^ @keyword.control.conditional
    ::done::
    ^ @punctuation.delimiter
      ^ @label
end
