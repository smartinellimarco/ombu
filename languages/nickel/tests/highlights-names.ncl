# note
^^^^^^ @comment.line
let f | Number -> Foo = fun x {a, ..} => x + 1 in
^^^ @keyword.storage.type
    ^ @function
      ^ @operator
        ^^^^^^ @type.builtin
               ^^ @operator
                  ^^^ @variable
                      ^ @operator
                        ^^^ @keyword.function
                            ^ @variable.parameter
                               ^ @variable.other.member
                                  ^^ @operator
                                      ^^ @operator
                                         ^ @variable.parameter
                                           ^ @operator
                                             ^ @constant.numeric
                                               ^^ @keyword
let rec g = import "a.ncl" in
    ^^^ @keyword.storage.modifier
            ^^^^^^ @keyword.control.import
                   ^^^^^^^ @string
{
  foo | doc "hi" | default = f 2.5,
  ^^^ @variable.other.member
        ^^^ @keyword.storage.modifier
            ^^^^ @comment.block.documentation
                   ^^^^^^^ @keyword.storage.modifier
                             ^ @function
                               ^^^ @constant.numeric
  bar.baz | String | optional = "a%{x}\n",
  ^^^ @variable.other.member
      ^^^ @variable.other.member
                     ^^^^^^^^ @keyword.storage.modifier
                                  ^^ @punctuation.special
                                    ^ @variable
                                     ^ @punctuation.special
                                      ^^ @constant.character.escape
  t = 'Foo 'Bar,
      ^^^^ @type.enum.variant
  l = [1, 2] |> std.array.map (fun y => y),
      ^ @punctuation.bracket
        ^ @punctuation.delimiter
             ^^ @operator
                ^^^ @variable
                          ^^^ @function
                                        ^ @variable.parameter
  m = if true then null else x |> match { 'A => 1, _ => 2 },
  ^ @variable.other.member
      ^^ @keyword.control.conditional
         ^^^^ @constant.builtin.boolean
              ^^^^ @keyword.control.conditional
                   ^^^^ @constant.builtin
                        ^^^^ @keyword.control.conditional
                                  ^^^^^ @keyword.control.conditional
                                                   ^ @variable.builtin
  c : forall a. Array a -> { _ : Dyn } = %blame% x,
      ^^^^^^ @keyword
             ^ @type.parameter
                ^^^^^ @type.builtin
                                          ^^^^^ @function.builtin
  include b,
  ^^^^^^^ @keyword
          ^ @variable.other.member
}
