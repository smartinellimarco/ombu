pragma circom 2.0.0;
^^^^^^ @keyword.directive
       ^^^^^^ @keyword.directive
              ^^^^^ @constant.numeric.float
include "a.circom";
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^ @string.special.path
// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
function f(a, b) {
^^^^^^^^ @keyword.function
         ^ @function
           ^ @variable.parameter
    var x[2] = [1, 2];
    ^^^ @keyword.storage.type
        ^ @variable
               ^ @punctuation.bracket
    for (var i = 0; i < 3; i++) { x[i] += a ** 2; }
    ^^^ @keyword.control.repeat
                            ^^ @operator
                                       ^^ @operator
                                          ^ @variable.parameter
                                            ^^ @operator
    while (a != 1) { a = a \ 2; }
    ^^^^^ @keyword.control.repeat
                           ^ @operator
    if (a == 1 && !b) { return a; } else { return b ? 1 : 2; }
    ^^ @keyword.control.conditional
                        ^^^^^^ @keyword.control.return
                                    ^^^^ @keyword.control.conditional
                                                    ^ @operator
                                                        ^ @operator
}
template custom Mm(N) {
^^^^^^^^ @keyword.storage.type
         ^^^^^^ @keyword.storage.modifier
                ^^ @type
                   ^ @constant
    signal input {binary} in[N];
    ^^^^^^ @keyword.storage.type
           ^^^^^ @keyword.storage.modifier
                  ^^^^^^ @attribute
                          ^^ @variable
                             ^ @constant
    signal output out;
           ^^^^^^ @keyword.storage.modifier
    component c = Kk(2);
    ^^^^^^^^^ @keyword.storage.type
              ^ @variable
                  ^^ @type
    c.in <== in[0];
      ^^ @variable.other.member
         ^^^ @operator
    assert(x > 1);
    ^^^^^^ @function.builtin
    x <== f(1);
          ^ @function
}
component main {public [a]} = Mm(2);
          ^^^^ @variable.builtin
                ^^^^^^ @keyword.storage.modifier
