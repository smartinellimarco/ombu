@Grab('org.a:b:1.0')
^^^^^ @attribute
      ^^^^^^^^^^^^^ @string
package a.b
^^^^^^^ @keyword.control.import
        ^ @namespace
          ^ @namespace

import static java.lang.Math.*
^^^^^^ @keyword.control.import
       ^^^^^^ @keyword.storage.modifier
              ^^^^ @namespace
                   ^^^^ @namespace
                        ^^^^ @type
                             ^ @operator
import a.b.C as D
^^^^^^ @keyword.control.import
       ^ @namespace
         ^ @namespace
           ^ @type
             ^^ @keyword.control.import
                ^ @type

/** Doc */
^^^^^^^^^^ @comment.block.documentation
abstract class Aa<T extends Bb> extends a.b.Cc<T> implements Dd, Ee permits Ff {
^^^^^^^^ @keyword.storage.modifier
         ^^^^^ @keyword.storage.type
               ^^ @type
                  ^ @type.parameter
                    ^^^^^^^ @keyword
                            ^^ @type
                                ^^^^^^^ @keyword
                                        ^ @namespace
                                          ^ @namespace
                                            ^^ @type
                                               ^ @type.parameter
                                                  ^^^^^^^^^^ @keyword
                                                             ^^ @type
                                                                 ^^ @type
                                                                    ^^^^^^^ @keyword
                                                                            ^^ @type
  private static final int MAX_SIZE = 0xFF
  ^^^^^^^ @keyword.storage.modifier
          ^^^^^^ @keyword.storage.modifier
                 ^^^^^ @keyword.storage.modifier
                       ^^^ @type.builtin
                           ^^^^^^^^ @constant
                                    ^ @operator
                                      ^^^^ @constant.numeric.integer
  List<Map<String, T>> items = new ArrayList<? super T>()
  ^^^^ @type.builtin
       ^^^ @type.builtin
           ^^^^^^ @type.builtin
                   ^ @type
                       ^^^^^ @variable.other.member
                             ^ @operator
                               ^^^ @keyword.operator
                                   ^^^^^^^^^ @constructor
                                             ^ @type.builtin
                                               ^^^^^ @keyword
                                                     ^ @type
  static { println 1 }
  ^^^^^^ @keyword.storage.modifier
           ^^^^^^^ @function.builtin
                   ^ @constant.numeric.integer
  Aa(int a, String... b) throws IOException { super(a) }
  ^^ @constructor
     ^^^ @type.builtin
         ^ @variable.parameter
            ^^^^^^ @type.builtin
                  ^^^ @operator
                      ^ @variable.parameter
                         ^^^^^^ @keyword
                                ^^^^^^^^^^^ @type
                                              ^^^^^ @variable.builtin
                                                    ^ @variable.parameter
  @Override(value = 'x') def <U> U get(U u) { this.items*.name }
  ^^^^^^^^^ @attribute
            ^^^^^ @variable.parameter
                  ^ @operator
                    ^^^ @string
                         ^^^ @keyword.storage.type
                              ^ @type.parameter
                                 ^ @type.parameter
                                   ^^^ @function.method
                                       ^ @type.parameter
                                         ^ @variable.parameter
                                              ^^^^ @variable.builtin
                                                   ^^^^^ @variable.other.member
                                                          ^^^^ @variable.other.member
  abstract void run()
  ^^^^^^^^ @keyword.storage.modifier
           ^^^^ @type.builtin
                ^^^ @function.method
}

trait Tt { int x }
^^^^^ @keyword.storage.type
      ^^ @type
           ^^^ @type.builtin
               ^ @variable.other.member
interface Ii { default void f() { } }
^^^^^^^^^ @keyword.storage.type
          ^^ @type
               ^^^^^^^ @keyword.storage.modifier
                       ^^^^ @type.builtin
                            ^ @function.method
enum Color { RED(1), GREEN; int y }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
                 ^ @constant.numeric.integer
                     ^^^^^ @type.enum.variant
                            ^^^ @type.builtin
                                ^ @variable.other.member
record Rr(int x) { }
^^^^^^ @keyword.storage.type
       ^^ @type
          ^^^ @type.builtin
              ^ @variable.parameter
@interface Aaa { int x() default 1 }
^^^^^^^^^^ @keyword.storage.type
           ^^^ @type
                 ^^^ @type.builtin
                     ^ @function.method
                         ^^^^^^^ @keyword
                                 ^ @constant.numeric.integer

def (head, *tail) = [1, 2.5, 1e5, 10L, 3G, 2f]
^^^ @keyword.storage.type
     ^^^^ @variable
           ^ @operator
            ^^^^ @variable
                  ^ @operator
                     ^ @constant.numeric.integer
                        ^^^ @constant.numeric.float
                             ^^^ @constant.numeric.float
                                  ^^^ @constant.numeric.integer
                                       ^^ @constant.numeric.integer
                                           ^^ @constant.numeric.float
(a, b) = [b, a]
 ^ @variable
    ^ @variable
       ^ @operator
          ^ @variable
             ^ @variable
def map = [a: 1, 'b': null, (c): true, 4: false, *: rest]
^^^ @keyword.storage.type
    ^^^ @variable
        ^ @operator
           ^ @variable.other.member
              ^ @constant.numeric.integer
                 ^^^ @string
                      ^^^^ @constant.builtin
                             ^ @variable
                                 ^^^^ @constant.builtin.boolean
                                       ^ @constant.numeric.integer
                                          ^^^^^ @constant.builtin.boolean
                                                 ^ @operator
                                                    ^^^^ @variable
def var = map?.a ?: map.'b' ?. c
^^^ @keyword.storage.type
    ^^^ @keyword.storage.type
        ^ @operator
          ^^^ @variable
               ^ @variable.other.member
                 ^^ @operator
                    ^^^ @variable
                        ^^^ @string
                               ^ @variable.other.member
var = a ? b[1..-1] : c?[0..<2]
^^^ @variable
    ^ @operator
      ^ @variable
        ^ @operator
          ^ @variable
            ^ @constant.numeric.integer
             ^^^ @operator
                ^ @constant.numeric.integer
                   ^ @operator
                     ^ @variable
                        ^ @constant.numeric.integer
                         ^^^ @operator
                            ^ @constant.numeric.integer
def re = value =~ /^a\/$b.*$/
^^^ @keyword.storage.type
    ^^ @variable
       ^ @operator
         ^^^^^ @variable
               ^^ @operator
                  ^ @string.regexp
                   ^ @operator
                    ^ @string.regexp
                     ^^ @constant.character.escape
                        ^ @variable
                         ^ @constant.character
                          ^^ @operator
                            ^ @string.regexp
def path = $/a $$b ${c}d/e/$
^^^ @keyword.storage.type
    ^^^^ @variable
         ^ @operator
           ^^^^ @string.regexp
               ^^ @constant.character.escape
                 ^^ @string.regexp
                     ^ @variable
                       ^^^^^ @string.regexp
def text = """a "quoted" ${ -> x } $y.z. $5 \t \u0041"""
^^^ @keyword.storage.type
    ^^^^ @variable
         ^ @operator
           ^^^^^^^^^^^^^^ @string
                            ^^ @operator
                               ^ @variable
                                    ^ @variable
                                      ^ @variable.other.member
                                       ^^^^^ @string
                                            ^^ @constant.character.escape
                                               ^^^^^^ @constant.character.escape
                                                     ^^^ @string
def f = { int a, b = 1 -> it + a }
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
          ^^^ @type.builtin
              ^ @variable.parameter
                 ^ @variable.parameter
                   ^ @operator
                     ^ @constant.numeric.integer
                       ^^ @operator
                          ^^ @variable.builtin
                             ^ @operator
                               ^ @variable.parameter
def g = (x, y) -> x ** y
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
         ^ @variable.parameter
            ^ @variable.parameter
               ^^ @operator
                  ^ @variable.parameter
                    ^^ @operator
                       ^ @variable.parameter
def h = String.&valueOf
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^^^^ @type
                ^^^^^^^ @function.method
def i = (String) x as List<Integer>
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
         ^^^^^^ @type.builtin
                 ^ @variable
                   ^^ @keyword.operator
                      ^^^^ @type.builtin
                           ^^^^^^^ @type.builtin
if (x instanceof Foo foo && y !instanceof Bar || z !in list) foo.bar(); else baz a, b: 1
^^ @keyword.control.conditional
    ^ @variable
      ^^^^^^^^^^ @keyword.operator
                 ^^^ @type
                     ^^^ @variable
                         ^^ @operator
                            ^ @variable
                              ^^^^^^^^^^^ @keyword.operator
                                          ^^^ @type
                                              ^^ @operator
                                                 ^ @variable
                                                   ^^^ @keyword.operator
                                                       ^^^^ @variable
                                                             ^^^ @variable
                                                                 ^^^ @function.method
                                                                        ^^^^ @keyword.control.conditional
                                                                             ^^^ @function
                                                                                 ^ @variable
                                                                                    ^ @variable.parameter
                                                                                       ^ @constant.numeric.integer
take 2 from 3
^^^^ @function
     ^ @constant.numeric.integer
       ^^^^ @function
            ^ @constant.numeric.integer
outer: for (int j = 0; j < 3; j++) { continue outer }
^^^^^ @label
       ^^^ @keyword.control.repeat
            ^^^ @type.builtin
                ^ @variable
                  ^ @operator
                    ^ @constant.numeric.integer
                       ^ @variable
                         ^ @operator
                           ^ @constant.numeric.integer
                              ^ @variable
                               ^^ @operator
                                     ^^^^^^^^ @keyword.control.repeat
                                              ^^^^^ @label
switch (x) {
^^^^^^ @keyword.control.conditional
        ^ @variable
  case Integer n when n > 0 -> 'positive'
  ^^^^ @keyword.control.conditional
       ^^^^^^^ @type.builtin
               ^ @variable
                 ^^^^ @keyword.control.conditional
                      ^ @variable
                        ^ @operator
                          ^ @constant.numeric.integer
                            ^^ @operator
                               ^^^^^^^^^^ @string
  case ~/a+/: break
  ^^^^ @keyword.control.conditional
       ^ @operator
        ^^ @string.regexp
          ^ @operator
           ^ @string.regexp
              ^^^^^ @keyword.control.repeat
  default: throw new a.b.Error('x')
  ^^^^^^^ @keyword.control.conditional
           ^^^^^ @keyword.control.exception
                 ^^^ @keyword.operator
                     ^ @namespace
                       ^ @namespace
                         ^^^^^ @constructor
                               ^^^ @string
}
try (def s = open()) { } catch (A | B e) { e.print() } finally { }
^^^ @keyword.control.exception
     ^^^ @keyword.storage.type
         ^ @variable
           ^ @operator
             ^^^^ @function
                         ^^^^^ @keyword.control.exception
                                ^ @type
                                  ^ @operator
                                    ^ @type
                                      ^ @variable.parameter
                                           ^ @variable.parameter
                                             ^^^^^ @function.method
                                                       ^^^^^^^ @keyword.control.exception
synchronized (lock) { assert x == 1 : 'message' }
^^^^^^^^^^^^ @keyword
              ^^^^ @variable
                      ^^^^^^ @keyword
                             ^ @variable
                               ^^ @operator
                                  ^ @constant.numeric.integer
                                      ^^^^^^^^^ @string
def "a feature with #x"() {
^^^ @keyword.storage.type
    ^^^^^^^^^^^^^^^^^^^ @string
  expect: x == y
  ^^^^^^ @label
          ^ @variable
            ^^ @operator
               ^ @variable
}
