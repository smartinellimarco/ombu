package a.b
^^^^^^^ @keyword.storage.type
        ^ @namespace
         ^ @punctuation.delimiter
import java.util.List
^^^^^^ @keyword.control.import
       ^^^^ @namespace
                 ^^^^ @type
/** a */
^^^^^^^^ @comment.block.documentation
@Attr("x")
^ @attribute
 ^^^^ @attribute
final case class Foo[T <: Bar](a: Int, b: List[T] = null) extends Baz with Q {
^^^^^ @keyword.storage.modifier
      ^^^^ @keyword.control.conditional
           ^^^^^ @keyword.storage.type
                 ^^^ @type
                     ^ @type.parameter
                       ^^ @operator
                          ^^^ @type
                               ^ @variable.parameter
                                  ^^^ @type.builtin
                                          ^^^^ @type
                                                  ^ @operator
                                                    ^^^^ @constant.builtin
                                                          ^^^^^^^ @keyword
                                                                  ^^^ @type
                                                                      ^^^^ @keyword
  private val c = 1.5
  ^^^^^^^ @keyword.storage.modifier
          ^^^ @keyword.storage.type
              ^ @variable.other.member
                  ^^^ @constant.numeric.float
  override def run(d: T): Unit = {
  ^^^^^^^^ @keyword.storage.modifier
           ^^^ @keyword.function
               ^^^ @function.method
                   ^ @variable.parameter
                          ^^^^ @type.builtin
    val x = new Foo(a)
    ^^^ @keyword.storage.type
        ^ @variable
            ^^^ @keyword.operator
                ^^^ @constructor
                    ^ @variable.parameter
    if (x == true) println(s"a $x ${x.c}")
    ^^ @keyword.control.conditional
        ^ @variable
          ^^ @operator
             ^^^^ @constant.builtin.boolean
                   ^^^^^^^ @function.builtin
                           ^ @function
                               ^ @punctuation.special
                                    ^ @variable
                                      ^ @variable.other.member
    for (i <- this.items) yield i
    ^^^ @keyword.control.repeat
           ^^ @operator
              ^^^^ @variable.builtin
                   ^^^^^ @variable.other.member
                          ^^^^^ @keyword.control.repeat
                                ^ @variable
    x match { case Some(y) => 'c'; case _ => MAX_SIZE }
      ^^^^^ @keyword.control.conditional
              ^^^^ @keyword.control.conditional
                   ^^^^ @type
                           ^^ @operator
                              ^^^ @constant.character
                                        ^ @variable.builtin
                                             ^^^^^^^^ @constant
    try throw Err(1) catch { case e: E => e.print() }
    ^^^ @keyword.control.exception
        ^^^^^ @keyword.control.exception
              ^^^ @constructor
                  ^ @constant.numeric.integer
                     ^^^^^ @keyword.control.exception
                                  ^ @variable
                                     ^ @type
                                            ^^^^^ @function.method
    List(1).map(z => z)
            ^^^ @function.method
                ^ @variable.parameter
                     ^ @variable.parameter
  }
}
enum Color:
^^^^ @keyword.storage.type
     ^^^^^ @type
  case Red, Green
  ^^^^ @keyword.storage.type
       ^^^ @type.enum.variant
            ^^^^^ @type.enum.variant
object O
^^^^^^ @keyword.storage.type
       ^ @type
// note
^^^^^^^ @comment.line
