#!/usr/bin/env -S vala
^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
#if !A && (B == "c")
^^^^ @keyword.directive
    ^ @operator
     ^ @variable
       ^^ @operator
           ^ @variable
             ^^ @operator
                ^^^ @string
public sealed class A : B {}
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword.storage.modifier
              ^^^^^ @keyword.storage.type
                    ^ @type
                        ^ @type
#endif
^^^^^^ @keyword.directive
[D ()]
 ^ @attribute
enum E { 32K }
^^^^ @keyword.storage.type
     ^ @type
         ^^^ @type.enum.variant
void f () {
^^^^ @type.builtin
     ^ @function
    const int G = 0b11;
    ^^^^^ @keyword.storage.type
          ^^^ @type.builtin
              ^ @constant
                ^ @operator
                  ^^^^ @constant.numeric.integer
    var (h, i) = j;
    ^^^ @keyword.storage.type
         ^ @variable
            ^ @variable
               ^ @operator
                 ^ @variable
    k (out l, (ref m, n) => m);
    ^ @function
       ^^^ @keyword.storage.modifier
           ^ @variable
               ^^^ @keyword.storage.modifier
                   ^ @variable.parameter
                      ^ @variable.parameter
                         ^^ @operator
                            ^ @variable
    var o = @"""p "q" $r $(s.t)""";
    ^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^^^^^^^^^^ @string
                       ^ @variable
                           ^ @variable
                             ^ @variable.other.member
                               ^^^ @string
    var u = /[/]v\/w/i;
    ^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^ @string.regexp
              ^ @constant.character
                ^ @string.regexp
                 ^^ @constant.character.escape
                   ^^^ @string.regexp
    unlock (x);
    ^^^^^^ @keyword
            ^ @variable
    x?[1, 2] = global::Y.z ();
    ^ @variable
     ^ @operator
       ^ @constant.numeric.integer
          ^ @constant.numeric.integer
             ^ @operator
               ^^^^^^^^ @namespace
                       ^ @variable
                         ^ @function.method
    var a = new B[1] { c };
    ^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^^^ @keyword.operator
                ^ @type
                  ^ @constant.numeric.integer
                       ^ @variable
    d = E () { f = 1UL, g = 2.5f };
    ^ @variable
      ^ @operator
        ^ @function
               ^ @variable.other.member
                 ^ @operator
                   ^^^ @constant.numeric.integer
                        ^ @variable.other.member
                          ^ @operator
                            ^^^^ @constant.numeric.float
}
