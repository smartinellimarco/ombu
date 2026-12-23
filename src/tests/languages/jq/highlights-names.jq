# c
^^^ @comment.line
import "a" as foo;
^^^^^^ @keyword.control.import
       ^^^ @string
           ^^ @keyword.control.import
              ^^^ @namespace
                 ^ @punctuation.delimiter
def f(x; $y): x + $y;
^^^ @keyword.function
    ^ @function
      ^ @variable.parameter
         ^^ @variable.parameter
              ^ @variable.parameter
                ^ @operator
                  ^^ @variable.parameter
.a.b[0] | .["k"]? // "x\(.y)"
 ^ @variable.other.member
     ^ @constant.numeric.integer
                ^ @operator
                  ^^ @operator
                       ^^ @punctuation.special
                          ^ @variable.other.member
                           ^ @punctuation.special
| if . == 1 then null elif true then foo::g else empty end
  ^^ @keyword.control.conditional
       ^^ @operator
            ^^^^ @keyword.control.conditional
                 ^^^^ @constant.builtin
                      ^^^^ @keyword.control.conditional
                           ^^^^ @constant.builtin.boolean
                                     ^^^^^^ @function
                                            ^^^^ @keyword.control.conditional
                                                 ^^^^^ @function.builtin
                                                       ^^^ @keyword.control.conditional
| reduce .[] as $i (0; . + $i)
  ^^^^^^ @keyword.control.repeat
             ^^ @keyword
                ^^ @variable
| {a: 1, "b": 2, $x}
   ^ @variable.other.member
         ^^^ @variable.other.member
                 ^^ @variable
| try error("x") catch .
  ^^^ @keyword.control.exception
      ^^^^^ @function.builtin
                 ^^^^^ @keyword.control.exception
| label $out | break $out
  ^^^^^ @keyword
        ^^^^ @label
               ^^^^^ @keyword.control.repeat
                     ^^^^ @label
| map(select(.a and .b or (.c | not))) | $__loc__ | ..
  ^^^ @function.builtin
                ^^^ @keyword.operator
                       ^^ @keyword.operator
                                         ^^^^^^^^ @constant.builtin
                                                    ^^ @operator
| @csv
   ^^^ @attribute
