package a.b
^^^^^^^ @keyword.storage.type
        ^ @namespace
         ^ @punctuation.delimiter
import kotlin.List
^^^^^^ @keyword.control.import
       ^^^^^^ @namespace
              ^^^^ @type
import a.foo
         ^^^ @function
/** a */
^^^^^^^^ @comment.block.documentation
@Attr("x")
^ @attribute
 ^^^^ @attribute
data class Foo<T>(val a: Int, b: T? = null) : Bar(), Baz {
^^^^ @keyword.storage.modifier
     ^^^^^ @keyword.storage.type
           ^^^ @type
               ^ @type.parameter
                  ^^^ @keyword.storage.type
                      ^ @variable.other.member
                         ^^^ @type.builtin
                                  ^ @operator
                                    ^ @operator
                                      ^^^^ @constant.builtin
                                            ^ @punctuation.delimiter
                                              ^^^ @constructor
                                                     ^^^ @type
    private val c = 1.5
    ^^^^^^^ @keyword.storage.modifier
            ^^^ @keyword.storage.type
                ^ @variable.other.member
                    ^^^ @constant.numeric.float
    override fun run(d: String): Unit {
    ^^^^^^^^ @keyword.storage.modifier
             ^^^ @keyword.function
                 ^^^ @function.method
                     ^ @variable.parameter
                        ^^^^^^ @type.builtin
                                 ^^^^ @type.builtin
        val x = Foo(a, e = 1)
        ^^^ @keyword.storage.type
            ^ @variable
                ^^^ @constructor
                    ^ @variable.other.member
                       ^ @variable.parameter
        if (x == true && x is Bar) return
        ^^ @keyword.control.conditional
              ^^ @operator
                 ^^^^ @constant.builtin.boolean
                      ^^ @operator
                           ^^ @keyword.operator
                              ^^^ @type
                                   ^^^^^^ @keyword.control.return
        println("a $x ${x.c}")
        ^^^^^^^ @function.builtin
                   ^ @punctuation.special
                    ^ @variable
                      ^^ @punctuation.special
                          ^ @variable.other.member
                           ^ @punctuation.special
        for (i in 0..10) { continue }
        ^^^ @keyword.control.repeat
               ^^ @keyword.control.repeat
                   ^^ @operator
                     ^^ @constant.numeric.integer
                           ^^^^^^^^ @keyword.control.repeat
        when (x) { 'c' -> MAX_SIZE; else -> this }
        ^^^^ @keyword.control.conditional
                   ^^^ @constant.character
                       ^^ @operator
                          ^^^^^^^^ @constant
                                    ^^^^ @keyword.control.conditional
                                            ^^^^ @variable.builtin
        try { throw Err() } catch (e: E) { e?.print() }
        ^^^ @keyword.control.exception
              ^^^^^ @keyword.control.exception
                    ^^^ @constructor
                            ^^^^^ @keyword.control.exception
                                   ^ @variable.parameter
                                      ^ @type
                                              ^^^^^ @function.method
        items.map { z -> z to it }
              ^^^ @function.method
                    ^ @variable.parameter
                         ^ @variable.parameter
                           ^^ @function.method
                              ^^ @variable.builtin
        x as T; ::foo
          ^^ @keyword.operator
                  ^^^ @function
    }
    companion object { fun go() {} }
    ^^^^^^^^^ @keyword.storage.modifier
              ^^^^^^ @keyword.storage.type
                           ^^ @function.method
}
enum class Color { RED }
^^^^ @keyword.storage.type
           ^^^^^ @type
                   ^^^ @type.enum.variant
fun String.ext() = 1
           ^^^ @function.method
// note
^^^^^^^ @comment.line
