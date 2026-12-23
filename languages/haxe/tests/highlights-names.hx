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
       ^^^^ @namespace
            ^^^^ @type
using StringTools;
^^^^^ @keyword.control.import
      ^^^^^^^^^^^ @type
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
                             ^^^ @type.builtin
                                 ^ @operator
                                   ^ @constant.numeric.integer
  final y:String = "a";
  ^^^^^ @keyword.storage.type
        ^ @variable.other.member
          ^^^^^^ @type.builtin
                 ^ @operator
                   ^^^ @string
  public function new(a:Int, ?b:Foo = "x") { super(a); this.y = b; }
  ^^^^^^ @keyword.storage.modifier
         ^^^^^^^^ @keyword.function
                  ^^^ @constructor
                      ^ @variable.parameter
                        ^^^ @type.builtin
                             ^ @operator
                              ^ @variable.parameter
                                ^^^ @type
                                    ^ @operator
                                      ^^^ @string
                                             ^^^^^ @variable.builtin
                                                   ^ @variable.parameter
                                                       ^^^^ @variable.builtin
                                                            ^ @variable.other.member
                                                              ^ @operator
                                                                ^ @variable.parameter
  override function f(x:Int):Void {
  ^^^^^^^^ @keyword.storage.modifier
           ^^^^^^^^ @keyword.function
                    ^ @function.method
                      ^ @variable.parameter
                        ^^^ @type.builtin
                             ^^^^ @type.builtin
    var s = 'hi ${x.y} $z';
    ^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^^^^ @string
                  ^ @variable.parameter
                    ^ @variable.other.member
                        ^ @variable
                         ^ @string
    for (i in 0...10) { trace(i); continue; }
    ^^^ @keyword.control.repeat
         ^ @variable
           ^^ @keyword.control.repeat
              ^ @constant.numeric.integer
               ^^^ @operator
                  ^^ @constant.numeric.integer
                        ^^^^^ @function.builtin
                              ^ @variable
                                  ^^^^^^^^ @keyword.control.repeat
    while (true) { break; }
    ^^^^^ @keyword.control.repeat
           ^^^^ @constant.builtin.boolean
                   ^^^^^ @keyword.control.repeat
    if (a == 1) { return; } else throw new Error("x");
    ^^ @keyword.control.conditional
        ^ @variable
          ^^ @operator
             ^ @constant.numeric.integer
                  ^^^^^^ @keyword.control.return
                            ^^^^ @keyword.control.conditional
                                 ^^^^^ @keyword.control.exception
                                       ^^^ @keyword.operator
                                           ^^^^^ @constructor
                                                 ^^^ @string
    switch (e) { case A: v; default: 3.5; }
    ^^^^^^ @keyword.control.conditional
            ^ @variable
                 ^^^^ @keyword.control.conditional
                      ^ @type
                         ^ @variable
                            ^^^^^^^ @keyword.control.conditional
                                     ^^^ @constant.numeric.float
    try { } catch (e:Dynamic) { }
    ^^^ @keyword.control.exception
            ^^^^^ @keyword.control.exception
                   ^ @variable.parameter
                     ^^^^^^^ @type.builtin
    var o = {a: 1, "b": 2};
    ^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
             ^ @variable.other.member
                ^ @constant.numeric.integer
                   ^^^ @string
                        ^ @constant.numeric.integer
    cast(x, Int);
    ^^^^ @keyword.operator
         ^ @variable.parameter
            ^^^ @type.builtin
    a.b.c(1);
    ^ @variable
      ^ @variable.other.member
        ^ @function.method
          ^ @constant.numeric.integer
    a = b ? c : null;
    ^ @variable
      ^ @operator
        ^ @variable
          ^ @operator
            ^ @variable
              ^ @operator
                ^^^^ @constant.builtin
  }
  @:keep var arr:Array<Int>;
  ^^^^^^ @attribute
         ^^^ @keyword.storage.type
             ^^^ @variable.other.member
                 ^^^^^ @type.builtin
                       ^^^ @type.builtin
}
enum Color { Red; Rgb(r:Int); }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
                  ^^^ @type.enum.variant
                      ^ @variable.parameter
                        ^^^ @type.builtin
@:coreApi private abstract B<T>(Array<T>) from Int to Int {
^^^^^^^^^ @attribute
          ^^^^^^^ @keyword.storage.modifier
                  ^^^^^^^^ @keyword.storage.type
                           ^ @type
                             ^ @type.parameter
                                ^^^^^ @type.builtin
                                      ^ @type
                                          ^^^^ @keyword
                                               ^^^ @type.builtin
                                                   ^^ @keyword
                                                      ^^^ @type.builtin
  #if (js && !flash)
  ^^^ @keyword.directive
      ^^^^^^^^^^^^^^ @constant
  @:op(A + B) static function g():haxe.Json return cast ~/a+/g;
  ^^^^ @attribute
       ^ @type
         ^ @operator
           ^ @type
              ^^^^^^ @keyword.storage.modifier
                     ^^^^^^^^ @keyword.function
                              ^ @function.method
                                  ^^^^ @namespace
                                       ^^^^ @type
                                            ^^^^^^ @keyword.control.return
                                                   ^^^^ @keyword.operator
                                                        ^^^ @string.regexp
                                                           ^^ @operator
                                                             ^ @constant.character
  #else
  ^^^^^ @keyword.directive
  static var z = 1;
  ^^^^^^ @keyword.storage.modifier
         ^^^ @keyword.storage.type
             ^ @variable
               ^ @operator
                 ^ @constant.numeric.integer
  #end
  ^^^^ @keyword.directive
}
typedef P = { > Q, ?a:Int->Void };
^^^^^^^ @keyword.storage.type
        ^ @type
          ^ @operator
              ^ @operator
                ^ @type
                   ^ @operator
                    ^ @variable.other.member
                      ^^^ @type.builtin
                         ^^ @operator
                           ^^^^ @type.builtin
enum abstract R(Int) { var One = 1; }
^^^^ @keyword.storage.type
     ^^^^^^^^ @keyword.storage.type
              ^ @type
                ^^^ @type.builtin
                       ^^^ @keyword.storage.type
                           ^^^ @type.enum.variant
                               ^ @operator
                                 ^ @constant.numeric.integer
function h() {
^^^^^^^^ @keyword.function
         ^ @function
  var k = [for (i => v in m) i => macro $e{v}];
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
           ^^^ @keyword.control.repeat
                ^ @variable
                  ^^ @operator
                     ^ @variable
                       ^^ @keyword.control.repeat
                          ^ @variable
                             ^ @variable
                               ^^ @operator
                                  ^^^^^ @keyword
                                           ^ @variable
  var l = (a, b) -> a is Foo ? 1. : 0xFF;
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
           ^ @variable.parameter
              ^ @variable.parameter
                 ^^ @operator
                    ^ @variable.parameter
                      ^^ @keyword.operator
                         ^^^ @type
                             ^ @operator
                               ^^ @constant.numeric.float
                                  ^ @operator
                                    ^^^^ @constant.numeric.integer
}
