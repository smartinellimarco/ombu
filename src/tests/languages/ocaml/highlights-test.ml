open Printf
^ @keyword.control.import
     ^^^^^^ @namespace

module Shape = struct
^ @keyword.storage.type
       ^^^^^ @namespace
             ^ @operator
               ^^^^^^ @keyword.storage.type
  type t = Circle of float | Empty
  ^^^^ @keyword.storage.type
       ^ @type
           ^^^^^^ @type.enum.variant
                  ^^ @keyword
                     ^^^^^ @type.builtin
end

exception Bad of string
^ @keyword.storage.type
          ^^^ @type.enum.variant
                 ^^^^^^ @type.builtin

let rec add ?(n = 1) x = function
^ @keyword.storage.type
    ^^^ @keyword.storage.modifier
        ^^^ @function
              ^ @variable.parameter
                     ^ @variable.parameter
                         ^^^^^^^^ @keyword.function
                  ^ @constant.numeric
  | Shape.Empty when true -> x +. 1.5
          ^^^^^ @type.enum.variant
                ^^^^ @keyword.control.conditional
                     ^^^^ @constant.builtin.boolean
                               ^^ @operator
                                  ^^^ @constant.numeric
  | _ -> if n > 1 then raise (Bad "a\n") else x
         ^^ @keyword.control.conditional
                       ^^^^^ @function.builtin
                                  ^^ @string
                                    ^^ @constant.character.escape

let () =
  for i = 0 to 3 do
  ^^^ @keyword.control.repeat
            ^^ @keyword.control.repeat
                 ^^ @keyword.control.repeat
    printf "%d %c" i 'c'
    ^^^^^^ @function
            ^^ @string.special
                     ^^^ @constant.character
  done
  ^^^^ @keyword.control.repeat
