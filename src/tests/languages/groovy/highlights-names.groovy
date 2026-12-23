#!/usr/bin/env groovy
^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
// c
^^^^ @comment.line
«/**
 * doc
 * @param a b
 */»
package a.b
^^^^^^^ @keyword.control.import
        ^ @namespace
import c.Dd
^^^^^^ @keyword.control.import
         ^^ @type
@Grab('x')
^ @attribute
 ^^^^ @attribute
class Aa<T> extends Bb {
^^^^^ @keyword.storage.type
      ^^ @type
        ^ @punctuation.bracket
         ^ @type.parameter
            ^^^^^^^ @keyword.storage.type
                    ^^ @type
  private static final int XX = 1
  ^^^^^^^ @keyword.storage.modifier
          ^^^^^^ @keyword.storage.modifier
                 ^^^^^ @keyword.storage.modifier
                       ^^^ @type.builtin
                           ^^ @constant
                                ^ @constant.numeric.integer
  def f(int a, b = 2) { return a + b }
  ^^^ @keyword.storage.type
      ^ @function
            ^ @variable.parameter
                        ^^^^^^ @keyword.control.return
                               ^ @variable.parameter
                                 ^ @operator
  @Override String toString() { "a ${b.c} $d" }
            ^^^^^^ @type
                   ^^^^^^^^ @function
                                ^^^ @string
                                   ^^ @punctuation.special
                                       ^ @variable.other.member
                                        ^ @punctuation.special
}
def x = [1, 2]
    ^ @variable
         ^ @constant.numeric.integer
def y = [a: 3, 'b': 4]
         ^ @variable.other.member
if (x == 1) { println 'hi' } else if (y in z) { throw new Ee() }
^^ @keyword.control.conditional
      ^^ @operator
              ^^^^^^^ @function
                             ^^^^ @keyword.control.conditional
                                        ^^ @keyword.operator
                                                ^^^^^ @keyword.control.exception
                                                      ^^^ @keyword.operator
                                                          ^^ @constructor
for (i in 1..3) { }
^^^ @keyword.control.repeat
       ^^ @keyword.control.repeat
           ^^ @operator
while (true) break
^^^^^ @keyword.control.repeat
       ^^^^ @constant.builtin.boolean
             ^^^^^ @keyword.control.repeat
switch (x) { case 1: break; default: foo() }
^^^^^^ @keyword.control.conditional
             ^^^^ @keyword.control.conditional
                            ^^^^^^^ @keyword.control.conditional
                                     ^^^ @function
try { } catch (E e) { } finally { }
^^^ @keyword.control.exception
        ^^^^^ @keyword.control.exception
                        ^^^^^^^ @keyword.control.exception
x.each { a, b -> a + b }
  ^^^^ @function.method
         ^ @variable.parameter
              ^^ @operator
                 ^ @function
x ? 1 : 2.5
  ^ @operator
      ^ @operator
        ^^^ @constant.numeric.float
s instanceof String
  ^^^^^^^^^^ @keyword.operator
enum Q { A }
^^^^ @keyword.storage.type
