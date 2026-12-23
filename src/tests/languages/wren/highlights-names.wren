// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
import "a" for B, C as D
^^^^^^ @keyword.control.import
       ^^^ @string.special.path
           ^^^ @keyword.control.import
                  ^ @type
                    ^^ @keyword.control.import
class Foo is Bar {
^^^^^ @keyword.storage.type
      ^^^ @type
          ^^ @keyword.storage.type
  construct new(a) { _x = a }
  ^^^^^^^^^ @keyword.function
            ^^^ @constructor
                ^ @variable.parameter
                     ^^ @variable.other.member
                        ^ @operator
                          ^ @variable.parameter
  x { _x }
  ^ @function.method
  x=(v) { _x = v }
  ^ @function.method
     ^ @variable.parameter
  +(o) { this.x + o }
  ^ @operator
         ^^^^ @variable.builtin
              ^ @variable.other.member
                ^ @operator
                  ^ @variable.parameter
  static make() { Foo.new(1) is Foo }
  ^^^^^^ @keyword.storage.modifier
         ^^^^ @function.method
                  ^^^ @type
                      ^^^ @function.method
                             ^^ @keyword.operator
  f(a) {
    var b = 1.5
    ^^^ @keyword.storage.type
        ^ @variable
            ^^^ @constant.numeric.float
    if (a == 1) return true else if (!a) { break }
    ^^ @keyword.control.conditional
          ^^ @operator
                ^^^^^^ @keyword.control.return
                       ^^^^ @constant.builtin.boolean
                            ^^^^ @keyword.control.conditional
                                           ^^^^^ @keyword.control.repeat
    for (i in 1..3) { System.print("hi %(i)") }
    ^^^ @keyword.control.repeat
           ^^ @keyword.control.repeat
              ^ @constant.numeric.integer
               ^^ @operator
                      ^^^^^^ @type.builtin
                             ^^^^^ @function.method
                                       ^^ @punctuation.special
                                          ^ @punctuation.special
    while (true) continue
    ^^^^^ @keyword.control.repeat
    l.each {|e| e.go(1) }
             ^ @variable.parameter
                ^ @variable.parameter
    var m = {"a": null}
                  ^^^^ @constant.builtin
    return a ? 0xFF : _x
             ^ @operator
                    ^ @operator
                      ^^ @variable.other.member
  }
}
