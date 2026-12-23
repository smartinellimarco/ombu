/** @name A */
^^^^^^^^^^^^^^ @comment.block.documentation
// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
import java
^^^^^^ @keyword.control.import
       ^^^^ @namespace
import a.b.C as D
       ^ @namespace
        ^ @punctuation.delimiter
             ^^ @keyword.control.import
                ^ @namespace
module M implements S { predicate p() { any() } }
^^^^^^ @keyword.storage.type
       ^ @namespace
         ^^^^^^^^^^ @keyword
                    ^ @type
                                        ^^^ @function.builtin
abstract class Foo extends @bar, Baz instanceof Q {
^^^^^^^^ @attribute
         ^^^^^ @keyword.storage.type
               ^^^ @type
                   ^^^^^^^ @keyword
                           ^^^^ @type
                                     ^^^^^^^^^^ @keyword
  string name;
  ^^^^^^ @type.builtin
         ^^^^ @variable.other.member
  Foo() { this = "a" and exists(int i | i > 0) }
  ^^^ @constructor
          ^^^^ @variable.builtin
               ^ @operator
                 ^^^ @string
                     ^^^ @keyword.operator
                         ^^^^^^ @keyword.operator
                                    ^ @variable.parameter
                                      ^ @punctuation.delimiter
                                        ^ @variable.parameter
  override string toString() { result = this.getName() + "x" }
  ^^^^^^^^ @attribute
                  ^^^^^^^^ @function.method
                               ^^^^^^ @variable.builtin
                                             ^^^^^^^ @function.method
                                                       ^ @operator
  predicate q(int a) { a in [1 .. 2] or not a != 2.5 }
                         ^^ @keyword.operator
                             ^ @constant.numeric.integer
                               ^^ @operator
                                     ^^ @keyword.operator
                                        ^^^ @keyword.operator
                                                 ^^^ @constant.numeric.float
}
newtype T = TA(int x) { x = 1 } or TB()
^^^^^^^ @keyword.storage.type
            ^^ @type.enum.variant
                   ^ @variable.parameter
                        ^ @variable.parameter
int f(int x) { if x = 1 then result = x else result = count(Foo g | g.q(x, _)) }
    ^ @function
               ^^ @keyword.control.conditional
                        ^^^^ @keyword.control.conditional
                                        ^^^^ @keyword.control.conditional
                                                      ^^^^^ @function.builtin
                                                                           ^ @variable.builtin
pragma[inline] predicate r(Foo a) { forall(Foo b | a = b implies b.q*(1)) }
       ^^^^^^ @attribute
               ^^^^^^^^^ @keyword.function
                                                         ^^^^^^^ @keyword.operator
                                                                    ^ @operator
from Foo f, int i
^^^^ @keyword.control
where i = max(int j | j = 1 | j order by j desc)
^^^^^ @keyword.control
                                ^^^^^ @keyword
                                      ^^ @keyword
                                           ^^^^ @keyword
select f, "msg" as m
^^^^^^ @keyword.control
