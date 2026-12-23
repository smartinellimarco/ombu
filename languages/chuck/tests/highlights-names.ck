// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
@import "a.ck"
^^^^^^^ @keyword.control.import
        ^^^^^^ @string.special.path
SinOsc s => dac;
^^^^^^ @type
       ^ @variable
         ^^ @operator
            ^^^ @variable.builtin
0.5 => s.gain;
^^^ @constant.numeric.float
        ^ @punctuation.delimiter
         ^^^^ @variable.other.member
fun void foo(int a, float b) {
^^^ @keyword.function
    ^^^^ @type.builtin
         ^^^ @function
                 ^ @variable.parameter
  1::second => now;
   ^^ @operator
     ^^^^^^ @type
               ^^^ @constant.builtin
  a + b => float c;
  ^ @variable.parameter
    ^ @operator
           ^^^^^ @type.builtin
                 ^ @variable
  return;
  ^^^^^^ @keyword.control.return
}
class Foo extends Bar {
^^^^^ @keyword.storage.type
          ^^^^^^^ @keyword
                  ^^^ @type
  "a" => string y;
  ^^^ @string
         ^^^^^^ @type.builtin
  @construct(int a) { a => x; }
  ^^^^^^^^^^ @constructor
  fun static int bar() { return x; }
      ^^^^^^ @keyword.storage.modifier
}
while (true) { if (x == 1) { break; } else { <<< x >>>; } }
^^^^^ @keyword.control.repeat
       ^^^^ @constant.builtin.boolean
               ^^ @keyword.control.conditional
                        ^ @constant.numeric.integer
                             ^^^^^ @keyword.control.repeat
                                      ^^^^ @keyword.control.conditional
                                             ^^^ @punctuation.bracket
                                                   ^^^ @punctuation.bracket
for (0 => int i; i < 10; i++) { spork ~ foo(i, 2.0); }
                          ^^ @operator
                                ^^^^^ @keyword
                                      ^ @operator
                                        ^^^ @function
new Foo @=> Foo @ f;
^^^ @keyword.operator
    ^^^ @type
                ^ @operator
me.dur();
^^ @variable.builtin
   ^^^ @function.method
null @=> f;
^^^^ @constant.builtin
x ? 1 : 0x2;
  ^ @operator
      ^ @operator
        ^^^ @constant.numeric.integer
