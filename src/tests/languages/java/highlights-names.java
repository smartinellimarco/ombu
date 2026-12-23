package a.b;
^^^^^^^ @keyword.storage.type
        ^ @namespace
         ^ @punctuation.delimiter
import java.util.List;
^^^^^^ @keyword.control.import
       ^^^^ @namespace
                 ^^^^ @type
import static java.util.List.*;
                             ^ @operator
/** a */
^^^^^^^^ @comment.block.documentation
@Attr(b = 1)
^ @attribute
 ^^^^ @attribute
      ^ @variable.other.member
          ^ @constant.numeric.integer
public final class Foo<T extends Bar> implements Baz {
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.modifier
             ^^^^^ @keyword.storage.type
                   ^^^ @type
                      ^ @punctuation.bracket
                       ^ @type.parameter
                         ^^^^^^^ @keyword
                                 ^^^ @type
                                      ^^^^^^^^^^ @keyword
  private static final int MAX_SIZE = 0x1f;
  ^^^^^^^ @keyword.storage.modifier
          ^^^^^^ @keyword.storage.modifier
                       ^^^ @type.builtin
                           ^^^^^^^^ @constant
                                      ^^^^ @constant.numeric.integer
  List<T> items;
       ^ @type
          ^^^^^ @variable.other.member
  public Foo(int a, String... b) throws IOException {
         ^^^ @constructor
                 ^ @variable.parameter
                              ^ @variable.parameter
                                 ^^^^^^ @keyword.control.exception
                                        ^^^^^^^^^^^ @type
    this.items = new ArrayList<>();
    ^^^^ @variable.builtin
        ^ @punctuation.delimiter
         ^^^^^ @variable.other.member
                 ^^^ @keyword.operator
                     ^^^^^^^^^ @constructor
    super();
    ^^^^^ @variable.builtin
  }
  void go() {
  ^^^^ @type.builtin
       ^^ @function.method
    var x = a + 1.5;
    ^^^ @type.builtin
        ^ @variable
            ^ @variable
              ^ @operator
                ^^^ @constant.numeric.float
    if (x instanceof Foo f) return;
    ^^ @keyword.control.conditional
          ^^^^^^^^^^ @keyword.operator
                     ^^^ @type
                            ^^^^^^ @keyword.control.return
    for (int i : items) { break out; }
    ^^^ @keyword.control.repeat
               ^ @keyword.control.repeat
                 ^^^^^ @variable.other.member
                          ^^^^^ @keyword.control.repeat
                                ^^^ @label
    try { throw new E("a"); } catch (E e) { e.print(); }
    ^^^ @keyword.control.exception
          ^^^^^ @keyword.control.exception
                    ^ @constructor
                      ^^^ @string
                              ^^^^^ @keyword.control.exception
                                       ^ @variable.parameter
                                            ^ @variable.parameter
                                              ^^^^^ @function.method
    switch (x) { case RED -> 'c'; default -> null; }
    ^^^^^^ @keyword.control.conditional
                 ^^^^ @keyword.control.conditional
                      ^^^ @type.enum.variant
                          ^^ @operator
                             ^^^ @constant.character
                                  ^^^^^^^ @keyword.control.conditional
                                             ^^^^ @constant.builtin
    Arrays.sort(x, (p, q) -> p, String::trim, true);
    ^^^^^^ @type
           ^^^^ @function.method
                             ^ @variable.parameter
                                      ^^ @punctuation.delimiter
                                        ^^^^ @function.method
                                              ^^^^ @constant.builtin.boolean
  }
}
enum Color { Red }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
// note
^^^^^^^ @comment.line
