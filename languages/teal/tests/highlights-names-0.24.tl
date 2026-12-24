local type A = require("b.c").A
^^^^^ @keyword
      ^^^^ @keyword.storage.type
           ^ @type
             ^ @operator
               ^^^^^^^ @function.builtin
                       ^^^^^ @string
                              ^ @type
local type B = require("b")
^^^^^ @keyword
      ^^^^ @keyword.storage.type
           ^ @type
             ^ @operator
               ^^^^^^^ @function.builtin
                       ^^^ @string

local record C
^^^^^ @keyword
      ^^^^^^ @keyword.storage.type
             ^ @type
   is D
   ^^ @keyword
      ^ @type
   where self.kind == "a\239\n"
   ^^^^^ @keyword
         ^^^^ @variable.builtin
              ^^^^ @variable.other.member
                   ^^ @operator
                      ^^ @string
                        ^^^^^^ @constant.character.escape
                              ^ @string

   macroexp: A
   ^^^^^^^^ @variable.other.member
             ^ @type
   __call: function(C, any...): any...
   ^^^^^^ @function
           ^^^^^^^^ @type.builtin
                    ^ @type
                       ^^^ @type.builtin
                                ^^^ @type.builtin
   lines: function((string | integer)...): (function(): (string...))
   ^^^^^ @function
          ^^^^^^^^ @type.builtin
                    ^^^^^^ @type.builtin
                           ^ @operator
                             ^^^^^^^ @type.builtin
                                            ^^^^^^^^ @type.builtin
                                                         ^^^^^^ @type.builtin
end
^^^ @keyword.storage.type

local function e(f: string, ...)
^^^^^ @keyword
      ^^^^^^^^ @keyword.function
               ^ @function
                 ^ @variable.parameter
                    ^^^^^^ @type.builtin
                            ^^^ @variable.parameter
   print(f, ...)
   ^^^^^ @function.builtin
         ^ @variable.parameter
            ^^^ @variable.parameter
end
^^^ @keyword.function
