// A small synth
^^^^^^^^^^^^^^^^ @comment.line
declare name "synth";
^^^^^^^ @keyword
        ^^^^ @attribute
             ^^^^^^^ @string
declare voice author "me";
^^^^^^^ @keyword
        ^^^^^ @function
              ^^^^^^ @attribute
                     ^^^^ @string
import("stdfaust.lib");
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^^^ @string.special.path
singleprecision eps = 1e-3f;
^^^^^^^^^^^^^^^ @keyword.storage.modifier
                ^^^ @variable
                    ^ @operator
                      ^^^^^ @constant.numeric.float
sf = library("music.lib");
^^ @variable
   ^ @operator
     ^^^^^^^ @keyword.control.import
             ^^^^^^^^^^^ @string.special.path

freq = hslider("freq[unit:Hz]", 440, 20, 20e3, 0.1) : si.smoo;
^^^^ @variable
     ^ @operator
       ^^^^^^^ @function.builtin
               ^^^^^^^^^^^^^^^ @string
                                ^^^ @constant.numeric.integer
                                     ^^ @constant.numeric.integer
                                         ^^^^ @constant.numeric.float
                                               ^^^ @constant.numeric.float
                                                    ^ @operator
                                                      ^^ @namespace
                                                         ^^^^ @variable.other.member
voice(f, g) = os.osc(f) * g + noise' @ 10, _ : +
^^^^^ @function
      ^ @variable.parameter
         ^ @variable.parameter
            ^ @operator
              ^^ @namespace
                 ^^^ @function
                     ^ @variable.parameter
                        ^ @operator
                          ^ @variable.parameter
                            ^ @operator
                              ^^^^^ @variable
                                   ^ @operator
                                     ^ @operator
                                       ^^ @constant.numeric.integer
                                         ^ @operator
                                           ^ @variable.builtin
                                             ^ @operator
                                               ^ @operator
with {
^^^^ @keyword
    noise = no.noise : *(-0.5) <: _, !;
    ^^^^^ @variable
          ^ @operator
            ^^ @namespace
               ^^^^^ @variable.other.member
                     ^ @operator
                       ^ @operator
                         ^ @operator
                          ^^^ @constant.numeric.float
                               ^^ @operator
                                  ^ @variable.builtin
                                   ^ @operator
                                     ^ @variable.builtin
    amp(n) = par(i, n, sin(i) ^ 2) :> /(n);
    ^^^ @function
        ^ @variable.parameter
           ^ @operator
             ^^^ @keyword.control.repeat
                 ^ @variable.parameter
                    ^ @variable.parameter
                       ^^^ @function.builtin
                           ^ @variable.parameter
                              ^ @operator
                                ^ @constant.numeric.integer
                                   ^^ @operator
                                      ^ @operator
                                        ^ @variable.parameter
};
counter = c letrec { 'c = c + 1 & 255; };
^^^^^^^ @variable
        ^ @operator
          ^ @variable
            ^^^^^^ @keyword
                     ^ @operator
                      ^ @variable
                        ^ @operator
                          ^ @variable
                            ^ @operator
                              ^ @constant.numeric.integer
                                ^ @operator
                                  ^^^ @constant.numeric.integer
fact = case { (0) => 1; (n) => n * fact(n - 1); };
^^^^ @variable
     ^ @operator
       ^^^^ @keyword.control.conditional
               ^ @constant.numeric.integer
                  ^^ @operator
                     ^ @constant.numeric.integer
                         ^ @variable.parameter
                            ^^ @operator
                               ^ @variable.parameter
                                 ^ @operator
                                   ^^^^ @function
                                        ^ @variable.parameter
                                          ^ @operator
                                            ^ @constant.numeric.integer
twice = \(x).(x xor 2 == x);
^^^^^ @variable
      ^ @operator
        ^ @keyword.function
          ^ @variable.parameter
              ^ @variable.parameter
                ^^^ @keyword.operator
                    ^ @constant.numeric.integer
                      ^^ @operator
                         ^ @variable.parameter
table = waveform {0, 1.5, -1}, ma.PI;
^^^^^ @variable
      ^ @operator
        ^^^^^^^^ @keyword
                  ^ @constant.numeric.integer
                     ^^^ @constant.numeric.float
                          ^ @operator
                           ^ @constant.numeric.integer
                             ^ @operator
                               ^^ @namespace
                                  ^^ @variable.other.member
tanh = ffunction(float tanhf|tanh (float), <math.h>, "");
^^^^ @variable
     ^ @operator
       ^^^^^^^^^ @keyword
                 ^^^^^ @type.builtin
                       ^^^^^ @function
                             ^^^^ @function
                                   ^^^^^ @type.builtin
                                           ^^^^^^^^ @string.special.path
                                                     ^^ @string.special.path
env = environment { a = 1; };
^^^ @variable
    ^ @operator
      ^^^^^^^^^^^ @keyword
                    ^ @variable
                      ^ @operator
                        ^ @constant.numeric.integer
process = vgroup("main", voice(freq, env.a) ~ mem) , select2(gate, -freq, prefix(1));
^^^^^^^ @variable.builtin
        ^ @operator
          ^^^^^^ @function.builtin
                 ^^^^^^ @string
                         ^^^^^ @function
                               ^^^^ @variable
                                     ^^^ @namespace
                                         ^ @variable.other.member
                                            ^ @operator
                                              ^^^ @function.builtin
                                                   ^ @operator
                                                     ^^^^^^^ @function.builtin
                                                             ^^^^ @variable
                                                                   ^ @operator
                                                                    ^^^^ @variable
                                                                          ^^^^^^ @function.builtin
                                                                                 ^ @constant.numeric.integer
<mdoc>
^^^^^^ @tag
The <equation>process</equation> is $x$.
^^^^ @comment.block.documentation
    ^^^^^^^^^^ @tag
              ^^^^^^^ @variable.builtin
                     ^^^^^^^^^^^ @tag
                                 ^^^ @comment.block.documentation
                                     ^ @comment.block.documentation
                                       ^ @comment.block.documentation
<listing dependencies="true"/>
^^^^^^^^ @tag
         ^^^^^^^^^^^^ @attribute
                     ^ @operator
                      ^^^^^^ @string
                            ^^ @tag
</mdoc>
^^^^^^^ @tag
