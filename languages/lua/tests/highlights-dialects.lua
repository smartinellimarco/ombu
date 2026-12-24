local a = b?.c?[1]?:d(2)?(3)
^^^^^ @keyword
      ^ @variable
        ^ @operator
          ^ @variable
             ^ @variable.other.member
                ^ @constant.numeric.integer
                    ^ @function.method
                      ^ @constant.numeric.integer
                          ^ @constant.numeric.integer
if !a && b != c || d then
^^ @keyword.control.conditional
   ^ @operator
    ^ @variable
      ^^ @operator
         ^ @variable
           ^^ @operator
              ^ @variable
                ^^ @operator
                   ^ @variable
                     ^^^^ @keyword.control.conditional
    n += 1
    ^ @variable
      ^^ @operator
         ^ @constant.numeric.integer
    continue
    ^^^^^^^^ @keyword.control.repeat
end
^^^ @keyword.control.conditional
continue = 1
         ^ @operator
           ^ @constant.numeric.integer
for _ in f() do goto continue ::continue:: end
^^^ @keyword.control.repeat
    ^ @variable
      ^^ @keyword.control.repeat
         ^ @function
             ^^ @keyword.control.repeat
                ^^^^ @keyword.control
                     ^^^^^^^^ @label
                                ^^^^^^^^ @label
                                           ^^^ @keyword.control.repeat

{
  "a/b.nvim",
  opts = { c = 1 },
  ^^^^ @variable.other.member
},
