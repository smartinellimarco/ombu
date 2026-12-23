use core::array::{ArrayTrait, Span as S};
^^^ @keyword.control.import
    ^^^^ @namespace
          ^^^^^ @namespace
                  ^^^^^^^^^^ @type
                                   ^^ @keyword
/// doc
^^^^^^^ @comment.line.documentation
#[derive(Drop)]
^^ @punctuation.bracket
  ^^^^^^ @attribute
         ^^^^ @type
pub struct P<T, +Drop<T>> { x: T, y: felt252 }
^^^ @keyword.storage.modifier
    ^^^^^^ @keyword.storage.type
           ^ @type
             ^ @type
                ^ @operator
                            ^ @variable.other.member
                                     ^^^^^^^ @type.builtin
trait IFoo<T> { fn get(self: @T) -> u128; }
^^^^^ @keyword.storage.type
      ^^^^ @type
                ^^ @keyword.function
                   ^^^ @function
                       ^^^^ @variable.parameter
                             ^ @operator
                                 ^^ @operator
impl FooImpl<T, impl I: Drop<T>> of IFoo<T> {
^^^^ @keyword.storage.type
     ^^^^^^^ @type
                ^^^^ @keyword.storage.type
                                 ^^ @keyword
    fn get(self: @T) -> u128 { self.x.read() }
                                      ^^^^ @function.method
}
enum E { A, B: u8 }
^^^^ @keyword.storage.type
     ^ @type
         ^ @type.enum.variant
const MAX: u32 = 0x10_u32;
^^^^^ @keyword.storage.modifier
      ^^^ @constant
                 ^^^^^^^^ @constant.numeric.integer
extern fn e(ref a: u8) -> u8 implicits(RangeCheck) nopanic;
^^^^^^ @keyword.storage.modifier
            ^^^ @keyword.storage.modifier
                             ^^^^^^^^^ @keyword.storage.modifier
                                                   ^^^^^^^ @keyword.storage.modifier
fn main() {
   ^^^^ @function
    let mut a = array![1];
    ^^^ @keyword.storage.type
        ^^^ @keyword.storage.modifier.mut
                ^^^^^ @function.macro
                     ^ @function.macro
    let s = "x"; let t = 'short';
            ^^^ @string
                         ^^^^^^^ @string
    if a.len() > 1 && !b { return; } else { }
    ^^ @keyword.control.conditional
               ^ @operator
                   ^^ @operator
                      ^ @operator
                           ^^^^^^ @keyword.control.return
                                     ^^^^ @keyword.control.conditional
    match e { E::A => 1, _ => 0 };
    ^^^^^ @keyword.control.conditional
              ^ @constant
                 ^ @constant
                   ^^ @operator
                         ^ @variable.builtin
    loop { break; }
    ^^^^ @keyword.control.repeat
           ^^^^^ @keyword.control.repeat
    while i != 1 { i += 1; }
    ^^^^^ @keyword.control.repeat
                     ^^ @operator
    for x in 0..3 { continue; }
    ^^^ @keyword.control.repeat
          ^^ @keyword.control.repeat
              ^^ @operator
                    ^^^^^^^^ @keyword.control.repeat
    let p = P { x: 1, ..q };
            ^ @constructor
                ^ @variable.other.member
    assert(true, 'x');
    ^^^^^^ @function
           ^^^^ @constant.builtin.boolean
}
// note
^^^^^^^ @comment.line
