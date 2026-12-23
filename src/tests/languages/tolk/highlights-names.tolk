// c
^^^^ @comment.line
tolk 1.0
^^^^ @keyword.directive
     ^^^ @constant.numeric.float
import "@stdlib/gas"
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^^ @string.special.path
const A: int = 0x1F;
^^^^^ @keyword.storage.type
      ^ @constant
         ^^^ @type.builtin
             ^ @operator
               ^^^^ @constant.numeric.integer
global g: cell;
^^^^^^ @keyword.storage.type
       ^ @variable
          ^^^^ @type.builtin
struct S<T> { x: int = 1; y: T }
^^^^^^ @keyword.storage.type
       ^ @type
        ^ @punctuation.bracket
         ^ @type.parameter
              ^ @variable.other.member
                             ^ @type.parameter
enum E { A }
^^^^ @keyword.storage.type
     ^ @type.enum
         ^ @type.enum.variant
@inline
^ @attribute
 ^^^^^^ @attribute
fun f<T>(a: uint32, mutate b: slice): int {
^^^ @keyword.function
    ^ @function
         ^ @variable.parameter
            ^^^^^^ @type.builtin
                    ^^^^^^ @keyword.storage.modifier
                              ^^^^^ @type.builtin
  val x = a + 1;
  ^^^ @keyword.storage.type
      ^ @variable
          ^ @variable.parameter
            ^ @operator
  if (x == 1) { return true } else { throw 5 }
  ^^ @keyword.control.conditional
        ^^ @operator
                ^^^^^^ @keyword.control.return
                       ^^^^ @constant.builtin.boolean
                              ^^^^ @keyword.control.conditional
                                     ^^^^^ @keyword.control.exception
  repeat (3) { b.loadInt(32); }
  ^^^^^^ @keyword.control.repeat
                 ^^^^^^^ @function.method
  while (true) { break; }
  ^^^^^ @keyword.control.repeat
                 ^^^^^ @keyword.control.repeat
  try { } catch (e, _) { }
  ^^^ @keyword.control.exception
          ^^^^^ @keyword.control.exception
                    ^ @variable.builtin
  match (x) { 1 => { }, else => null }
  ^^^^^ @keyword.control.conditional
                ^^ @operator
                                ^^^^ @constant.builtin
  val o = S { x: 1, y };
          ^ @type
              ^ @variable.other.member
  return foo(o.x) as int;
         ^^^ @function
               ^ @variable.other.member
                  ^^ @keyword.operator
}
fun int.g(self): int asm "INC"
        ^ @function.method
          ^^^^ @variable.builtin
                     ^^^ @keyword
get fun h() { return self.x }
^^^ @keyword.storage.modifier
        ^ @function
                     ^^^^ @variable.builtin
