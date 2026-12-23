// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
Foo : Bar {
^^^ @type
      ^^^ @type
	classvar <>a;
 ^^^^^^^^ @keyword.storage.type
            ^ @variable.other.member
	*new { |x, y = 2| ^super.new.init(x) }
  ^^^ @function.method
        ^ @punctuation.bracket
         ^ @variable.parameter
              ^ @operator
                 ^ @punctuation.bracket
                   ^ @keyword.control.return
                    ^^^^^ @variable.builtin
                          ^^^ @function.method
	init { arg z; this.b = z }
 ^^^^ @function.method
        ^^^ @keyword.storage.type
            ^ @variable.parameter
               ^^^^ @variable.builtin
}
(
SynthDef(\a, { |out| var s; s = SinOsc.ar(out, mul: 0.1); Out.ar(out, s ! 2) }).add;
^^^^^^^^ @type
         ^^ @string.special.symbol
                     ^^^ @keyword.storage.type
                         ^ @variable
                                ^^^^^^ @type
                                       ^^ @function.method
                                          ^^^ @variable.parameter
                                               ^^^ @variable.parameter
                                                    ^^^ @constant.numeric.float
                                                                        ^ @operator
                                                                          ^ @constant.numeric.integer
)
~x = [1, "a\n", $c];
^ @variable.builtin
 ^ @variable.builtin
         ^^ @string
           ^^ @constant.character.escape
                ^^ @constant.character
if (a == 1, { true }, { nil });
^^ @keyword.control.conditional
      ^^ @operator
              ^^^^ @constant.builtin.boolean
                        ^^^ @constant.builtin
0x1F.neg;
^^^^ @constant.numeric.integer
{ |i| i.postln }.value(3);
                 ^^^^^ @function.method
