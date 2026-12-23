module A.B
^^^^^^ @keyword.storage.type
       ^ @namespace
open System
^^^^ @keyword.control.import
     ^^^^^^ @namespace
/// doc
^^^^^^^ @comment.line.documentation
[<Literal>]
^^ @attribute
  ^^^^^^^ @attribute
let x = 1
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^ @constant.numeric.integer
let rec f (a: int) b =
    ^^^ @keyword.storage.modifier
        ^ @function
           ^ @variable.parameter
            ^ @punctuation.delimiter
              ^^^ @type.builtin
                   ^ @variable.parameter
    match a with
    ^^^^^ @keyword.control.conditional
            ^^^^ @keyword.control.conditional
    | Some n when n > 1 -> n
    ^ @operator
      ^^^^ @type.enum.variant
           ^ @variable
             ^^^^ @keyword.control.conditional
                    ^ @operator
                        ^^ @operator
                           ^ @variable
    | _ -> 2.5
      ^ @variable.builtin
           ^^^ @constant.numeric.float
type Shape =
^^^^ @keyword.storage.type
     ^^^^^ @type
    | Circle of r: float
      ^^^^^^ @type.enum.variant
             ^^ @keyword
                ^ @variable.other.member
                   ^^^^^ @type.builtin
    | Bar
type P = { Name: string; mutable Age: int option }
           ^^^^ @variable.other.member
                 ^^^^^^ @type.builtin
                         ^^^^^^^ @keyword.storage.modifier
                                          ^^^^^^ @type.builtin
type C(x: int) =
       ^ @variable.parameter
    let y = x
    member this.Foo a = a + y
    ^^^^^^ @keyword.function
           ^^^^ @variable.builtin
                ^^^ @function.method
                    ^ @variable.parameter
                            ^ @variable
    interface I with
    ^^^^^^^^^ @keyword.storage.type
              ^ @type
        member _.B = 1
               ^ @variable.builtin
                 ^ @function.method
let g = async {
        ^^^^^ @function.macro
    let! z = f 1 "a"
    ^^^^ @keyword.storage.type
             ^ @function
                 ^^^ @string
    return List.map (fun q -> q.Name) [1; 2] |> h
    ^^^^^^ @keyword.control.return
           ^^^^ @namespace
                ^^^ @function
                     ^^^ @keyword.function
                         ^ @variable.parameter
                              ^ @variable.parameter
                                ^^^^ @variable.other.member
                                      ^ @punctuation.bracket
                                        ^ @punctuation.delimiter
                                                ^ @function
}
let w = if true then None else failwith 'a'
        ^^ @keyword.control.conditional
           ^^^^ @constant.builtin.boolean
                ^^^^ @keyword.control.conditional
                     ^^^^ @type.enum.variant
                          ^^^^ @keyword.control.conditional
                               ^^^^^^^^ @keyword.control.exception
                                        ^^^ @constant.character
let v = Circle(())
        ^^^^^^ @constructor
let s = $"a{x}"
           ^ @punctuation.special
            ^ @variable
#if DEBUG
^^^ @keyword.directive
#endif
^^^^^^ @keyword.directive
// note
^^^^^^^ @comment.line
