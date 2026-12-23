// a
^^^^ @comment.line
open Belt
^^^^ @keyword.control.import
     ^^^^ @namespace
@module("a") external go: (int, ~b: string) => unit = "go"
 ^^^^^^ @attribute
             ^^^^^^^^ @keyword.storage.type
                      ^^ @function
                                 ^ @variable.parameter
type rec t<'a> = Foo(int) | Bar | #red
^^^^ @keyword.storage.type
     ^^^ @keyword.storage.modifier
          ^ @punctuation.bracket
           ^^ @type.parameter
             ^ @punctuation.bracket
                 ^^^ @type.enum.variant
                     ^^^ @type.builtin
                          ^ @operator
                                ^ @operator
type r = {mutable a: string, b: array<'a>}
          ^^^^^^^ @keyword.storage.modifier
                  ^ @variable.other.member
                                ^^^^^ @type.builtin
                                      ^^ @type.parameter
module M = {
^^^^^^ @keyword.storage.type
       ^ @namespace
  let run = async (x, ~y=10) => await go(x, ~b="a")
  ^^^ @keyword.storage.type
      ^^^ @function
            ^^^^^ @keyword.control
                   ^ @variable.parameter
                       ^ @variable.parameter
                         ^^ @constant.numeric
                             ^^ @operator
                                ^^^^^ @keyword.control
                                      ^^ @function
                                         ^ @variable.parameter
                                             ^ @variable.parameter
                                               ^^^ @string
}
let v = if true { `a${x}` } else { 'c' }
    ^ @variable
        ^^ @keyword.control.conditional
           ^^^^ @constant.builtin.boolean
                    ^^ @punctuation.special
                       ^ @punctuation.special
                            ^^^^ @keyword.control.conditional
                                   ^^^ @constant.character
let w = switch v { | Foo(n) => M.run(n) | _ => () }
        ^^^^^^ @keyword.control.conditional
                     ^^^ @type.enum.variant
                         ^ @variable
                               ^ @namespace
                                 ^^^ @function
                                          ^ @variable.builtin
let z = w->Array.map(q => q.name ++ "b\n")
         ^^ @operator
                 ^^^ @function
                     ^ @variable.parameter
                          ^ @variable.parameter
                            ^^^^ @variable.other.member
                                 ^^ @operator
                                      ^^ @constant.character.escape
for i in 0 to 10 { Js.log(i * 2) }
^^^ @keyword.control.repeat
    ^ @variable
      ^^ @keyword.control.repeat
           ^^ @keyword.control.repeat
                      ^^^ @function
                            ^ @operator
let e = <div id="a"> {b} </div>
        ^ @punctuation.bracket
         ^^^ @tag
             ^^ @attribute
%raw("1")
 ^^^ @function.macro
