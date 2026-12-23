// c
^^^^ @comment.line
/// doc
^^^^^^^ @comment.line.documentation
package "x"
^^^^^^^ @keyword.control.import
        ^^^ @string
import { "a/b" @l }
^^^^^^ @keyword.control.import
         ^^^^^ @string
               ^^ @namespace
pub(all) enum Color { Red; Rgb(Int, g~ : Int) } derive(Show, Eq)
^^^ @keyword.storage.modifier
   ^ @punctuation.bracket
         ^^^^ @keyword.storage.type
              ^^^^^ @type.enum
                      ^^^ @type.enum.variant
                           ^^^ @type.enum.variant
                               ^^^ @type.builtin
                                       ^ @punctuation.delimiter
                                                ^^^^^^ @keyword
                                                       ^^^^ @type
struct Point[T] { x : Int; mut y : T }
^^^^^^ @keyword.storage.type
       ^^^^^ @type
             ^ @type.parameter
                  ^ @variable.other.member
                           ^^^ @keyword.storage.modifier
pub fn[T : Show] add(a : Int, b~ : Int, c? : Int = 1) -> Int raise MyErr {
    ^^ @keyword.function
           ^^^^ @type
                 ^^^ @function
                     ^ @variable.parameter
                              ^ @variable.parameter
                               ^ @operator
                                         ^ @operator
                                                      ^^ @operator
                                                             ^^^^^ @keyword.control.exception
                                                                   ^^^^^ @type
  let mut x = a + b
  ^^^ @keyword.storage.type
          ^ @variable
              ^ @variable.parameter
                ^ @operator
  for i = 0; i < 10; i = i + 1 { println("hi \{x}\n") }
  ^^^ @keyword.control.repeat
               ^ @operator
                                 ^^^^^^^ @function
                                             ^^ @punctuation.special
                                                ^ @punctuation.special
                                                 ^^ @constant.character.escape
  for e in arr { continue }
        ^^ @keyword.control.repeat
                 ^^^^^^^^ @keyword.control.repeat
  match c { Some(v) => v; [a, .. rest] => 1; 1..<2 => 3; _ => 4 }
  ^^^^^ @keyword.control.conditional
            ^^^^ @type.enum.variant
                    ^^ @operator
                                              ^^^ @operator
                                                      ^ @constant.numeric.integer
                                                         ^ @variable.builtin
  if x == 1 { return true } else { raise Foo("a") }
  ^^ @keyword.control.conditional
              ^^^^^^ @keyword.control.return
                     ^^^^ @constant.builtin.boolean
                            ^^^^ @keyword.control.conditional
  try { f(x) } catch { E => 1 }
  ^^^ @keyword.control.exception
               ^^^^^ @keyword.control.exception
  arr.map(fn(x) { x * 2.5 }).fold(init=0, (a, b) => a + b)
     ^^^^ @function.method
                      ^^^ @constant.numeric.float
                                  ^^^^ @variable.parameter
  let s = Point::{ x: 1, y: 'c' }
                   ^ @variable.other.member
                            ^^^ @constant.character
  @list.new()
  ^^^^^ @namespace
        ^^^ @function
  a |> f
    ^^ @operator
  s.x
   ^^ @variable.other.member
}
fn Point::new(x : Int) -> Point { x }
        ^^ @punctuation.delimiter
          ^^^ @function.method
trait Shape : Show { area(Self) -> Double }
^^^^^ @keyword.storage.type
      ^^^^^ @type
                     ^^^^ @function.method
                          ^^^^ @type.builtin
impl Shape for Point with area(self) { self.x }
^^^^ @keyword.function
           ^^^ @keyword
                     ^^^^ @keyword
                          ^^^^ @function.method
                               ^^^^ @variable.builtin
                                       ^^^^ @variable.parameter
test "name" { assert_eq(1, 1) }
^^^^ @keyword.function
              ^^^^^^^^^ @function
const MAX : Int = 1
^^^^^ @keyword.storage.type
      ^^^ @constant
#deprecated
^ @attribute
extern "C" fn foo() -> Unit = "foo"
       ^^^ @string.special
