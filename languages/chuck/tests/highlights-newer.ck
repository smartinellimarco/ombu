@import { "a.ck", "b.ck" }
^^^^^^^ @keyword.directive
          ^^^^^^ @string.special.path
                  ^^^^^^ @string.special.path
@doc "what it does"
^^^^ @keyword.directive
     ^^^^^^^^^^^^^^ @comment.block.documentation
public class A extends B implements C {
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.type
             ^ @type
               ^^^^^^^ @keyword
                       ^ @type
                         ^^^^^^^^^^ @keyword
                                    ^ @type
  static int LIMIT;
  ^^^^^^ @keyword.storage.modifier
         ^^^ @type.builtin
             ^^^^^ @constant
  fun @destruct() { }
  ^^^ @keyword.function
      ^^^^^^^^^ @constructor
  fun pure void c(float d[], E @ e);
  ^^^ @keyword.function
      ^^^^ @keyword.storage.modifier
           ^^^^ @type.builtin
                ^ @function.method
                  ^^^^^ @type.builtin
                        ^ @variable.parameter
                             ^ @type
                               ^ @operator
                                 ^ @variable.parameter
}
fun int @operator =>(A a, A b) { return typeof a == null; }
^^^ @keyword.function
    ^^^ @type.builtin
        ^^^^^^^^^ @keyword.function
                  ^^ @operator
                     ^ @type
                       ^ @variable.parameter
                          ^ @type
                            ^ @variable.parameter
                                 ^^^^^^ @keyword.control.return
                                        ^^^^^^ @keyword.operator
                                               ^ @variable.parameter
                                                 ^^ @operator
                                                    ^^^^ @constant.builtin
fun int[] f() { return [1, 2]; }
^^^ @keyword.function
    ^^^ @type.builtin
          ^ @function
                ^^^^^^ @keyword.control.return
                        ^ @constant.numeric.integer
                           ^ @constant.numeric.integer
SinOsc s(440, .5) => LPF l => adc;
^^^^^^ @type
       ^ @variable
         ^^^ @constant.numeric.integer
              ^^ @constant.numeric.float
                  ^^ @operator
                     ^^^ @type
                         ^ @variable
                           ^^ @operator
                              ^^^ @variable.builtin
"a\n" + 'b' => string t;
^^ @string
  ^^ @constant.character.escape
    ^ @string
      ^ @operator
        ^^^ @constant.character
            ^^ @operator
               ^^^^^^ @type.builtin
                      ^ @variable
@(1, 2) $ vec2 => global vec2 v;
  ^ @constant.numeric.integer
     ^ @constant.numeric.integer
        ^ @operator
          ^^^^ @type.builtin
               ^^ @operator
                  ^^^^^^ @keyword.storage.modifier
                         ^^^^ @type.builtin
                              ^ @variable
#(1, 2) + %(1, pi / 2) => complex w;
  ^ @constant.numeric.integer
     ^ @constant.numeric.integer
        ^ @operator
            ^ @constant.numeric.integer
               ^^ @constant.builtin
                  ^ @operator
                    ^ @constant.numeric.integer
                       ^^ @operator
                          ^^^^^^^ @type.builtin
                                  ^ @variable
for (auto x : v) { s =< dac; }
^^^ @keyword.control.repeat
     ^^^^ @type.builtin
          ^ @variable
              ^ @variable
                   ^ @variable
                     ^^ @operator
                        ^^^ @variable.builtin
s --> l <-- s;
^ @variable
  ^^^ @operator
      ^ @variable
        ^^^ @operator
            ^ @variable
