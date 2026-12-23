(** a *)
^^^^^^^^ @comment.block.documentation
open Std
^^^^ @keyword.control.import
     ^^^ @namespace
module M = struct
^^^^^^ @keyword.storage.type
       ^ @namespace
           ^^^^^^ @keyword.storage.type
  type 'a t = Foo of int | Bar
  ^^^^ @keyword.storage.type
       ^^ @type.parameter
          ^ @type
              ^^^ @type.enum.variant
                  ^^ @keyword
                     ^^^ @type.builtin
                         ^ @operator
  type r = { mutable a : string; b : 'a t }
             ^^^^^^^ @keyword.storage.modifier
                     ^ @variable.other.member
                       ^ @punctuation.delimiter
                         ^^^^^^ @type.builtin
                                     ^^ @type.parameter
  exception Bad
  ^^^^^^^^^ @keyword.storage.type
            ^^^ @type.enum.variant
  let rec f x ~y ?(z = 1) = g x y + z
  ^^^ @keyword.storage.type
      ^^^ @keyword.storage.modifier
          ^ @function
            ^ @variable.parameter
              ^ @operator
               ^ @variable.parameter
                     ^ @operator
                       ^ @constant.numeric
                            ^ @function
                              ^ @variable.parameter
                                ^ @variable.parameter
                                  ^ @operator
  let h = fun (q : int) -> q
      ^ @function
          ^^^ @keyword.function
               ^ @variable.parameter
                        ^^ @operator
                           ^ @variable.parameter
  let v = if true then "a" else 'c'
          ^^ @keyword.control.conditional
             ^^^^ @constant.builtin.boolean
                  ^^^^ @keyword.control.conditional
                       ^^^ @string
                           ^^^^ @keyword.control.conditional
                                ^^^ @constant.character
  let w = match v with Foo n -> M.f n | _ -> ()
          ^^^^^ @keyword.control.conditional
                ^ @variable
                  ^^^^ @keyword.control.conditional
                       ^^^ @type.enum.variant
                           ^ @variable
                                ^ @namespace
                                  ^ @function
                                    ^ @variable
                                        ^ @variable.builtin
                                             ^^ @punctuation.bracket
  let () = try raise Bad with Bad -> r.a <- "b"
      ^^ @punctuation.bracket
           ^^^ @keyword.control.exception
               ^^^^^ @function.builtin
                         ^^^^ @keyword.control.exception
                                       ^ @variable.other.member
                                         ^^ @operator
  let z = for i = 1 to 10 do ignore i done
          ^^^ @keyword.control.repeat
                    ^^ @keyword.control.repeat
                          ^^ @keyword.control.repeat
                             ^^^^^^ @function.builtin
                                      ^^^^ @keyword.control.repeat
  let l = [1; 2] |> List.map f
          ^ @punctuation.bracket
            ^ @punctuation.delimiter
                 ^^ @operator
                    ^^^^ @namespace
                         ^^^ @function
                             ^ @function
end
^^^ @keyword
(* note *)
^^^^^^^^^^ @comment.block
