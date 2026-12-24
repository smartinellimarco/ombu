// c
^^^^ @comment.line
/* d /* e */ */
^^^^^^^^^^^^^^^ @comment.block
Foo[slot] : Bar {
^^^ @type
    ^^^^ @variable
            ^^^ @type
	classvar <>a, >b = 1;
 ^^^^^^^^ @keyword.storage.type
          ^^ @operator
            ^ @variable.other.member
               ^ @operator
                ^ @variable.other.member
                  ^ @operator
                    ^ @constant.numeric.integer
	const <c = \d;
 ^^^^^ @keyword.storage.type
       ^ @operator
        ^ @constant
          ^ @operator
            ^^ @string.special.symbol
	*new { |x, y = 2 ... z| ^super.new.init(x) }
 ^ @operator
  ^^^ @function.method
         ^ @variable.parameter
            ^ @variable.parameter
              ^ @operator
                ^ @constant.numeric.integer
                  ^^^ @operator
                      ^ @variable.parameter
                         ^ @keyword.control.return
                          ^^^^^ @variable.builtin
                                ^^^ @function.method
                                    ^^^^ @function.method
                                         ^ @variable.parameter
	init { arg z = 1.neg; _Prim; this.b = z }
 ^^^^ @function.method
        ^^^ @keyword.storage.type
            ^ @variable.parameter
              ^ @operator
                ^ @constant.numeric.integer
                  ^^^ @function.method
                       ^^^^^ @function.builtin
                              ^^^^ @variable.builtin
                                   ^ @function.method
                                     ^ @operator
                                       ^ @variable.parameter
	+ { |other| ^other }
 ^ @operator
      ^^^^^ @variable.parameter
             ^ @keyword.control.return
              ^^^^^ @variable.parameter
}
(
SynthDef(\a, { |out| var s; s = SinOsc.ar(out, mul: 0.1); Out.ar(out, s ! 2) }).add;
^^^^^^^^ @constructor
         ^^ @string.special.symbol
                ^^^ @variable.parameter
                     ^^^ @keyword.storage.type
                         ^ @variable
                            ^ @variable
                              ^ @operator
                                ^^^^^^ @type
                                       ^^ @function.method
                                          ^^^ @variable.parameter
                                               ^^^^ @variable.parameter
                                                    ^^^ @constant.numeric.float
                                                          ^^^ @type
                                                              ^^ @function.method
                                                                 ^^^ @variable.parameter
                                                                      ^ @variable
                                                                        ^ @operator
                                                                          ^ @constant.numeric.integer
                                                                                ^^^ @function.method
)
~x = [1, "a\n// b", $c, 'd e', pi, -4s, 16rFF, 2pi];
^^ @variable
   ^ @operator
      ^ @constant.numeric.integer
         ^^ @string
           ^^ @constant.character.escape
             ^^^^^ @string
                    ^^ @constant.character
                        ^^^^^ @string.special.symbol
                               ^^ @constant.builtin
                                   ^ @operator
                                    ^^ @constant.numeric.float
                                        ^^^^^ @constant.numeric.integer
                                               ^^^ @constant.numeric.float
if (a == 1, { true }, { nil });
^^ @keyword.control.conditional
    ^ @variable
      ^^ @operator
         ^ @constant.numeric.integer
              ^^^^ @constant.builtin.boolean
                        ^^^ @constant.builtin
{ |i| i.postln +.s 3 max: 4 }.value(3)
   ^ @variable.parameter
      ^ @variable.parameter
        ^^^^^^ @function.method
               ^ @operator
                 ^ @variable
                   ^ @constant.numeric.integer
                     ^^^^ @function.method
                          ^ @constant.numeric.integer
                              ^^^^^ @function.method
                                    ^ @constant.numeric.integer
(a: 1, \b: 2, 3: thisThread).play
 ^^ @variable.other.member
    ^ @constant.numeric.integer
       ^^ @variable.other.member
           ^ @constant.numeric.integer
              ^ @constant.numeric.integer
                 ^^^^^^^^^^ @variable.builtin
                             ^^^^ @function.method
#c, d ...e = (1, 3..9)
 ^ @variable
    ^ @variable
      ^^^ @operator
         ^ @variable
           ^ @operator
              ^ @constant.numeric.integer
                 ^ @constant.numeric.integer
                  ^^ @operator
                    ^ @constant.numeric.integer
{: f ** 2, f <- g[1..], f.odd }
   ^ @variable
     ^^ @operator
        ^ @constant.numeric.integer
           ^ @variable
             ^^ @operator
                ^ @variable
                  ^ @constant.numeric.integer
                   ^^ @operator
                        ^ @variable
                          ^^^ @function.method
`h.i = _.j
^ @operator
 ^ @variable
   ^ @function.method
     ^ @operator
       ^ @variable.builtin
         ^ @function.method
