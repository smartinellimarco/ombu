// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
/** doc */
^^^^^^^^^^ @comment.block.documentation
package a;
^^^^^^^ @keyword.control.import
        ^ @namespace
import haxe.Json;
^^^^^^ @keyword.control.import
           ^ @punctuation.delimiter
            ^^^^ @type
using StringTools;
^^^^^ @keyword.control.import
class Foo implements I {
^^^^^ @keyword.storage.type
      ^^^ @type
          ^^^^^^^^^^ @keyword
                     ^ @type
  public static inline var X:Int = 1;
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^ @keyword.storage.modifier
                ^^^^^^ @keyword.storage.modifier
                       ^^^ @keyword.storage.type
                           ^ @variable.other.member
                            ^ @punctuation.delimiter
                             ^^^ @type.builtin
                                 ^ @operator
                                   ^ @constant.numeric.integer
  final y:String = "a";
  ^^^^^ @keyword.storage.type
        ^ @variable.other.member
          ^^^^^^ @type
                   ^^^ @string
  public function new(a:Int, ?b:Foo = "x") { super(a); this.y = b; }
         ^^^^^^^^ @keyword.function
                  ^^^ @constructor
                      ^ @variable.parameter
                             ^ @operator
                                ^^^ @type
                                             ^^^^^ @variable.builtin
                                                   ^ @variable.parameter
                                                       ^^^^ @variable.builtin
                                                            ^ @variable.other.member
  override function f(x:Int):Void {
  ^^^^^^^^ @keyword.storage.modifier
                    ^ @function.method
    var s = 'hi ${x.y} $z';
        ^ @variable
                ^^ @punctuation.special
                     ^ @punctuation.special
                       ^ @punctuation.special
                        ^ @variable
    for (i in 0...10) { trace(i); continue; }
    ^^^ @keyword.control.repeat
         ^ @variable
           ^^ @keyword.control.repeat
                        ^^^^^ @function.builtin
                              ^ @variable
                                  ^^^^^^^^ @keyword.control.repeat
    while (true) { break; }
    ^^^^^ @keyword.control.repeat
           ^^^^ @constant.builtin.boolean
                   ^^^^^ @keyword.control.repeat
    if (a == 1) { return; } else throw new Error("x");
    ^^ @keyword.control.conditional
          ^^ @operator
                  ^^^^^^ @keyword.control.return
                            ^^^^ @keyword.control.conditional
                                 ^^^^^ @keyword.control.exception
                                       ^^^ @keyword.operator
                                           ^^^^^ @type
    switch (e) { case A: v; default: 3.5; }
    ^^^^^^ @keyword.control.conditional
                 ^^^^ @keyword.control.conditional
                            ^^^^^^^ @keyword.control.conditional
                                     ^^^ @constant.numeric.float
    try { } catch (e:Dynamic) { }
    ^^^ @keyword.control.exception
            ^^^^^ @keyword.control.exception
                   ^ @variable.parameter
    var o = {a: 1, "b": 2};
             ^ @variable.other.member
                      ^ @punctuation.delimiter
    cast(x, Int);
    ^^^^ @keyword.operator
    a.b.c(1);
      ^ @variable.other.member
        ^ @function.method
    a = b ? c : null;
          ^ @operator
              ^ @operator
                ^^^^ @constant.builtin
  }
  @:keep var arr:Array<Int>;
  ^^ @attribute
    ^^^^ @attribute
                      ^ @punctuation.bracket
                          ^ @punctuation.bracket
}
enum Color { Red; Rgb(r:Int); }
^^^^ @keyword.storage.type
     ^^^^^ @type.enum
             ^^^ @type.enum.variant
                  ^^^ @type.enum.variant
