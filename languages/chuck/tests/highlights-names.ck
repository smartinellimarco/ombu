// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
@import "a.ck"
^^^^^^^ @keyword.directive
        ^^^^^^ @string.special.path
SinOsc s => dac;
^^^^^^ @type
       ^ @variable
         ^^ @operator
            ^^^ @variable.builtin
0.5 => s.gain;
^^^ @constant.numeric.float
    ^^ @operator
       ^ @variable
         ^^^^ @variable.other.member
fun void foo(int a, float b) {
^^^ @keyword.function
    ^^^^ @type.builtin
         ^^^ @function
             ^^^ @type.builtin
                 ^ @variable.parameter
                    ^^^^^ @type.builtin
                          ^ @variable.parameter
  1::second => now;
  ^ @constant.numeric.integer
   ^^ @operator
     ^^^^^^ @type.builtin
            ^^ @operator
               ^^^ @variable.builtin
  a + b => float c;
  ^ @variable.parameter
    ^ @operator
      ^ @variable.parameter
        ^^ @operator
           ^^^^^ @type.builtin
                 ^ @variable
  return;
  ^^^^^^ @keyword.control.return
}
class Foo extends Bar {
^^^^^ @keyword.storage.type
      ^^^ @type
          ^^^^^^^ @keyword
                  ^^^ @type
  "a" => string y;
  ^^^ @string
      ^^ @operator
         ^^^^^^ @type.builtin
                ^ @variable
  fun @construct(int a) { a => x; }
  ^^^ @keyword.function
      ^^^^^^^^^^ @constructor
                 ^^^ @type.builtin
                     ^ @variable.parameter
                          ^ @variable.parameter
                            ^^ @operator
                               ^ @variable
  fun static int bar() { return x; }
  ^^^ @keyword.function
      ^^^^^^ @keyword.storage.modifier
             ^^^ @type.builtin
                 ^^^ @function.method
                         ^^^^^^ @keyword.control.return
                                ^ @variable
}
while (true) { if (x == 1) { break; } else { <<< x >>>; } }
^^^^^ @keyword.control.repeat
       ^^^^ @constant.builtin.boolean
               ^^ @keyword.control.conditional
                   ^ @variable
                     ^^ @operator
                        ^ @constant.numeric.integer
                             ^^^^^ @keyword.control.repeat
                                      ^^^^ @keyword.control.conditional
                                                 ^ @variable
for (0 => int i; i < 10; i++) { spork ~ foo(i, 2.0); }
^^^ @keyword.control.repeat
     ^ @constant.numeric.integer
       ^^ @operator
          ^^^ @type.builtin
              ^ @variable
                 ^ @variable
                   ^ @operator
                     ^^ @constant.numeric.integer
                         ^ @variable
                          ^^ @operator
                                ^^^^^ @keyword.operator
                                      ^ @operator
                                        ^^^ @function
                                            ^ @variable
                                               ^^^ @constant.numeric.float
new Foo @=> Foo @ f;
^^^ @keyword.operator
    ^^^ @type
        ^^^ @operator
            ^^^ @type
                ^ @operator
                  ^ @variable
me.dur();
^^ @variable.builtin
   ^^^ @function.method
null @=> f;
^^^^ @constant.builtin
     ^^^ @operator
         ^ @variable
x ? 1 : 0x2;
^ @variable
  ^ @operator
    ^ @constant.numeric.integer
      ^ @operator
        ^^^ @constant.numeric.integer
