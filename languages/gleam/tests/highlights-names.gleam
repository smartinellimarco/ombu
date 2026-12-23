//// a
^^^^^^ @comment.line.documentation
import gleam/io.{println, type A} as b
^^^^^^ @keyword.control.import
       ^^^^^ @namespace
             ^^ @namespace
                 ^^^^^^^ @function
                               ^ @type
                                  ^^ @keyword
                                     ^ @namespace
/// a
^^^^^ @comment.line.documentation
@external(erlang, "a", "b")
^^^^^^^^^ @attribute
          ^^^^^^ @constant.builtin
pub opaque type Foo(a) {
^^^ @keyword.storage.modifier
    ^^^^^^ @keyword.storage.modifier
           ^^^^ @keyword.storage.type
                ^^^ @type
                    ^ @type.parameter
  Bar(x: Int, y: List(a))
  ^^^ @type.enum.variant
      ^ @variable.other.member
         ^^^ @type.builtin
                 ^^^^ @type.builtin
                      ^ @type.parameter
}
const max = 10
^^^^^ @keyword.storage.type
      ^^^ @constant
          ^ @operator
            ^^ @constant.numeric.integer

pub fn run(label x: Int) -> Nil {
    ^^ @keyword.function
       ^^^ @function
           ^^^^^ @label
                 ^ @variable.parameter
  let y = io.print(x) |> go
  ^^^ @keyword.storage.type
      ^ @variable
          ^^ @namespace
             ^^^^^ @function
                   ^ @variable.parameter
                      ^^ @operator
                         ^^ @function
  case y {
  ^^^^ @keyword.control.conditional
       ^ @variable
    Ok(z) -> z.name
    ^^ @type.enum.variant
       ^ @variable
             ^ @variable
               ^^^^ @variable.other.member
    True | _ -> Foo(x: 1.5)
    ^^^^ @constant.builtin.boolean
         ^ @operator
           ^ @variable.builtin
                ^^^ @type.enum.variant
                    ^ @variable.other.member
                       ^^^ @constant.numeric.float
    _ if y > 1 -> "a\\n"
      ^^ @keyword.control.conditional
           ^ @operator
                    ^^ @constant.character.escape
  }
  use c <- f(#(1, 2).0, with: 1)
  ^^^ @keyword
      ^ @variable
        ^^ @operator
           ^ @function
             ^ @punctuation.bracket
                     ^ @constant.numeric.integer
                        ^^^^ @label
  todo
  ^^^^ @keyword.control.exception
}
// note
^^^^^^^ @comment.line
