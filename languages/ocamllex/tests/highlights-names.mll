{
open Parser (* The tokens *)
^^^^ @keyword.control.import
     ^^^^^^ @namespace
            ^^^^^^^^^^^^^^^^ @comment.block
exception Error of string
^^^^^^^^^ @keyword.storage.type
          ^^^^^ @type.enum.variant
                ^^ @keyword
                   ^^^^^^ @type.builtin
}

let digit = ['0'-'9' '_' ''' '\n']
^^^ @keyword
    ^^^^^ @constant
          ^ @operator
             ^^^ @constant.character
                ^ @operator
                 ^^^ @constant.character
                     ^^^ @constant.character
                         ^^^ @constant.character
                             ^ @constant.character
                              ^^ @constant.character.escape
                                ^ @constant.character
let word = [^ 'a'-'z' '"']+ # digit
^^^ @keyword
    ^^^^ @constant
         ^ @operator
            ^ @operator
              ^^^ @constant.character
                 ^ @operator
                  ^^^ @constant.character
                      ^^^ @constant.character
                          ^ @operator
                            ^ @operator
                              ^^^^^ @constant

refill { fun k lexbuf -> k lexbuf }
^^^^^^ @keyword
         ^^^ @keyword.function
             ^ @variable.parameter
               ^^^^^^ @variable.parameter
                      ^^ @operator
                         ^ @function
                           ^^^^^^ @variable.parameter

(* The words of a store *)
^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.block
rule token depth = parse
^^^^ @keyword
     ^^^^^ @function
           ^^^^^ @variable.parameter
                 ^ @operator
                   ^^^^^ @keyword
  | [' ' '\t'] { token depth lexbuf }
  ^ @operator
     ^^^ @constant.character
         ^ @constant.character
          ^^ @constant.character.escape
            ^ @constant.character
                 ^^^^^ @function
                       ^^^^^ @variable
                             ^^^^^^ @variable
  | digit+ as n { INT (int_of_string n) }
  ^ @operator
    ^^^^^ @constant
         ^ @operator
           ^^ @keyword
              ^ @variable
                  ^^^ @type.enum.variant
                       ^^^^^^^^^^^^^ @function
                                     ^ @variable
  | "let\x20" | word? as w (digit as d) { WORD (w, d) }
  ^ @operator
    ^^^^ @string
        ^^^^ @constant.character.escape
            ^ @string
              ^ @operator
                ^^^^ @constant
                    ^ @operator
                      ^^ @keyword
                         ^ @variable
                            ^^^^^ @constant
                                  ^^ @keyword
                                     ^ @variable
                                          ^^^^ @type.enum.variant
                                                ^ @variable
                                                   ^ @variable
  | _ as c { raise (Error (String.make 1 c)) }
  ^ @operator
    ^ @constant.builtin
      ^^ @keyword
         ^ @variable
             ^^^^^ @function.builtin
                    ^^^^^ @type.enum.variant
                           ^^^^^^ @namespace
                                  ^^^^ @function
                                       ^ @constant.numeric
                                         ^ @variable
  | eof { EOF }
  ^ @operator
    ^^^ @constant.builtin
          ^^^ @type.enum.variant

and comment = shortest
^^^ @keyword
    ^^^^^^^ @function
            ^ @operator
              ^^^^^^^^ @keyword
  "*)" { () }
  ^^^^ @string

{
let read text = token 0 (Lexing.from_string text)
^^^ @keyword.storage.type
    ^^^^ @function
         ^^^^ @variable.parameter
              ^ @operator
                ^^^^^ @function
                      ^ @constant.numeric
                         ^^^^^^ @namespace
                                ^^^^^^^^^^^ @function
                                            ^^^^ @variable.parameter
}
