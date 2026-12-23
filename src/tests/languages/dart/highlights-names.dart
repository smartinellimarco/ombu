import 'package:a.dart' as a;
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^^^^^ @string
                        ^^ @keyword.control.import
                           ^ @namespace
/// a
^^^^^ @comment.line.documentation
@override
^ @attribute
 ^^^^^^^^ @attribute
abstract class Foo<T> extends Bar with Q implements Baz {
^^^^^^^^ @keyword.storage.modifier
         ^^^^^ @keyword.storage.type
               ^^^ @type
                   ^ @type.parameter
                      ^^^^^^^ @keyword
                              ^^^ @type
                                  ^^^^ @keyword
                                         ^^^^^^^^^^ @keyword
  final int? a = 1.5;
  ^^^^^ @keyword.storage.modifier
        ^^^ @type.builtin
           ^ @operator
             ^ @variable.other.member
               ^ @operator
                 ^^^ @constant.numeric.float
  static const MAX = 10;
  ^^^^^^ @keyword.storage.modifier
         ^^^^^ @keyword.storage.modifier
               ^^^ @constant
                     ^^ @constant.numeric.integer
  Foo(this.a, {required this.b}) : c = 1, super();
  ^^^ @constructor
           ^ @variable.other.member
               ^^^^^^^^ @keyword.storage.modifier
                        ^^^^ @variable.builtin
                             ^ @variable.other.member
                                   ^ @variable.other.member
                                          ^^^^^ @variable.builtin
  factory Foo.of() => Foo();
  ^^^^^^^ @keyword.storage.modifier
              ^^ @constructor
                      ^^^ @constructor
  String get name => 'a$b ${c}\n';
  ^^^^^^ @type.builtin
         ^^^ @keyword
             ^^^^ @variable.other.member
                  ^^ @operator
                       ^ @punctuation.special
                        ^ @variable
                          ^^ @punctuation.special
                            ^ @variable
                              ^^ @constant.character.escape
  Future<void> run(T d) async {
  ^^^^^^ @type.builtin
         ^^^^ @type.builtin
               ^^^ @function.method
                   ^ @type.parameter
                     ^ @variable.parameter
                        ^^^^^ @keyword.control
    var x = await d.e.go(f: 0x1f);
    ^^^ @type.builtin
        ^ @variable
            ^^^^^ @keyword.control
                  ^ @variable.parameter
                    ^ @variable.other.member
                      ^^ @function.method
                         ^ @variable.parameter
                            ^^^^ @constant.numeric.integer
    if (x == true && x is Foo) return null;
    ^^ @keyword.control.conditional
        ^ @variable
          ^^ @operator
             ^^^^ @constant.builtin.boolean
                  ^^ @operator
                       ^^ @keyword.operator
                               ^^^^^^ @keyword.control.return
                                      ^^^^ @constant.builtin
    for (final z in x) { continue; }
    ^^^ @keyword.control.repeat
                 ^^ @keyword.control.repeat
                         ^^^^^^^^ @keyword.control.repeat
    switch (x) { case 1: break; default: throw Err(); }
    ^^^^^^ @keyword.control.conditional
                 ^^^^ @keyword.control.conditional
                         ^^^^^ @keyword.control.repeat
                                ^^^^^^^ @keyword.control.conditional
                                         ^^^^^ @keyword.control.exception
                                               ^^^ @constructor
    try { } on E catch (e) { rethrow; } finally { }
    ^^^ @keyword.control.exception
            ^^ @keyword.control.exception
                 ^^^^^ @keyword.control.exception
                        ^ @variable.parameter
                             ^^^^^^^ @keyword.control.exception
                                        ^^^^^^^ @keyword.control.exception
    print(x); x..go(); #sym;
    ^^^^^ @function.builtin
               ^^ @operator
                 ^^ @function.method
                       ^^^^ @string.special.symbol
  }
}
enum Color { red }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
// note
^^^^^^^ @comment.line
