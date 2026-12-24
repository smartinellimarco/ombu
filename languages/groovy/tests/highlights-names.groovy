#!/usr/bin/env groovy
^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
// c
^^^^ @comment.line
/**
 ^^ @comment.block.documentation
 * doc
 ^ @comment.block.documentation
   ^^^ @comment.block.documentation
 * @param a b
 ^ @comment.block.documentation
   ^^^^^^ @keyword
          ^ @variable.parameter
 */
 ^ @comment.block.documentation
package a.b
^^^^^^^ @keyword.control.import
        ^ @namespace
          ^ @namespace
import c.Dd
^^^^^^ @keyword.control.import
       ^ @namespace
         ^^ @type
@Grab('x')
^^^^^ @attribute
      ^^^ @string
class Aa<T> extends Bb {
^^^^^ @keyword.storage.type
      ^^ @type
         ^ @type.parameter
            ^^^^^^^ @keyword
                    ^^ @type
  private static final int XX = 1
  ^^^^^^^ @keyword.storage.modifier
          ^^^^^^ @keyword.storage.modifier
                 ^^^^^ @keyword.storage.modifier
                       ^^^ @type.builtin
                           ^^ @constant
                              ^ @operator
                                ^ @constant.numeric.integer
  def f(int a, b = 2) { return a + b }
  ^^^ @keyword.storage.type
      ^ @function.method
        ^^^ @type.builtin
            ^ @variable.parameter
               ^ @variable.parameter
                 ^ @operator
                   ^ @constant.numeric.integer
                        ^^^^^^ @keyword.control.return
                               ^ @variable.parameter
                                 ^ @operator
                                   ^ @variable.parameter
  @Override String toString() { "a ${b.c} $d" }
  ^^^^^^^^^ @attribute
            ^^^^^^ @type.builtin
                   ^^^^^^^^ @function.method
                                ^^^ @string
                                     ^ @variable
                                       ^ @variable.other.member
                                           ^ @variable
                                            ^ @string
}
def x = [1, 2]
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
         ^ @constant.numeric.integer
            ^ @constant.numeric.integer
def y = [a: 3, 'b': 4]
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
         ^ @variable.other.member
            ^ @constant.numeric.integer
               ^^^ @string
                    ^ @constant.numeric.integer
if (x == 1) { println 'hi' } else if (y in z) { throw new Ee() }
^^ @keyword.control.conditional
    ^ @variable
      ^^ @operator
         ^ @constant.numeric.integer
              ^^^^^^^ @function.builtin
                      ^^^^ @string
                             ^^^^ @keyword.control.conditional
                                  ^^ @keyword.control.conditional
                                      ^ @variable
                                        ^^ @keyword.operator
                                           ^ @variable
                                                ^^^^^ @keyword.control.exception
                                                      ^^^ @keyword.operator
                                                          ^^ @constructor
for (i in 1..3) { }
^^^ @keyword.control.repeat
     ^ @variable
       ^^ @keyword.control.repeat
          ^ @constant.numeric.integer
           ^^ @operator
             ^ @constant.numeric.integer
while (true) break
^^^^^ @keyword.control.repeat
       ^^^^ @constant.builtin.boolean
             ^^^^^ @keyword.control.repeat
switch (x) { case 1: break; default: foo() }
^^^^^^ @keyword.control.conditional
        ^ @variable
             ^^^^ @keyword.control.conditional
                  ^ @constant.numeric.integer
                     ^^^^^ @keyword.control.repeat
                            ^^^^^^^ @keyword.control.conditional
                                     ^^^ @function
try { } catch (E e) { } finally { }
^^^ @keyword.control.exception
        ^^^^^ @keyword.control.exception
               ^ @type
                 ^ @variable.parameter
                        ^^^^^^^ @keyword.control.exception
x.each { a, b -> a + b }
^ @variable
  ^^^^ @function.method
         ^ @variable.parameter
            ^ @variable.parameter
              ^^ @operator
                 ^ @variable.parameter
                   ^ @operator
                     ^ @variable.parameter
x ? 1 : 2.5
^ @variable
  ^ @operator
    ^ @constant.numeric.integer
      ^ @operator
        ^^^ @constant.numeric.float
s instanceof String
^ @variable
  ^^^^^^^^^^ @keyword.operator
             ^^^^^^ @type.builtin
enum Q { A }
^^^^ @keyword.storage.type
     ^ @type
         ^ @type.enum.variant
