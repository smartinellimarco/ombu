import 'package:a.dart' as a;
^^^^^^ @_
       ^^^^^^^^^^^^^^^^ @_
                        ^^ @_
                           ^ @_
/// a
^^^^^ @_
@override
^ @_
 ^^^^^^^^ @_
abstract class Foo<T> extends Bar with Q implements Baz {
^^^^^^^^ @_
         ^^^^^ @_
               ^^^ @_
                   ^ @_
                      ^^^^^^^ @_
                              ^^^ @_
                                  ^^^^ @_
                                         ^^^^^^^^^^ @_
  final int? a = 1.5;
  ^^^^^ @_
        ^^^ @_
           ^ @_
             ^ @_
               ^ @_
                 ^^^ @_
  static const MAX = 10;
  ^^^^^^ @_
         ^^^^^ @_
               ^^^ @_
                     ^^ @_
  Foo(this.a, {required this.b}) : c = 1, super();
  ^^^ @_
           ^ @_
               ^^^^^^^^ @_
                        ^^^^ @_
                             ^ @_
                                   ^ @_
                                          ^^^^^ @_
  factory Foo.of() => Foo();
  ^^^^^^^ @_
              ^^ @_
                      ^^^ @_
  String get name => 'a$b ${c}\n';
  ^^^^^^ @_
         ^^^ @_
             ^^^^ @_
                  ^^ @_
                       ^ @_
                        ^ @_
                          ^^ @_
                            ^ @_
                              ^^ @_
  Future<void> run(T d) async {
  ^^^^^^ @_
         ^^^^ @_
               ^^^ @_
                   ^ @_
                     ^ @_
                        ^^^^^ @_
    var x = await d.e.go(f: 0x1f);
    ^^^ @_
        ^ @_
            ^^^^^ @_
                  ^ @_
                    ^ @_
                      ^^ @_
                         ^ @_
                            ^^^^ @_
    if (x == true && x is Foo) return null;
    ^^ @_
        ^ @_
          ^^ @_
             ^^^^ @_
                  ^^ @_
                       ^^ @_
                               ^^^^^^ @_
                                      ^^^^ @_
    for (final z in x) { continue; }
    ^^^ @_
                 ^^ @_
                         ^^^^^^^^ @_
    switch (x) { case 1: break; default: throw Err(); }
    ^^^^^^ @_
                 ^^^^ @_
                         ^^^^^ @_
                                ^^^^^^^ @_
                                         ^^^^^ @_
                                               ^^^ @_
    try { } on E catch (e) { rethrow; } finally { }
    ^^^ @_
            ^^ @_
                 ^^^^^ @_
                        ^ @_
                             ^^^^^^^ @_
                                        ^^^^^^^ @_
    print(x); x..go(); #sym;
    ^^^^^ @_
               ^^ @_
                 ^^ @_
                       ^^^^ @_
  }
}
enum Color { red }
^^^^ @_
     ^^^^^ @_
             ^^^ @_
// note
^^^^^^^ @_
