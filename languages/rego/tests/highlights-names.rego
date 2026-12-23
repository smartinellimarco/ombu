# c
^^^ @comment.line
package a.b
^^^^^^^ @keyword.control.import
        ^ @namespace
          ^ @namespace
import data.x as y
^^^^^^ @keyword.control.import
            ^ @namespace
              ^^ @keyword
                 ^ @variable
default allow := false
^^^^^^^ @keyword
        ^^^^^ @function
              ^^ @operator
                 ^^^^^ @constant.builtin.boolean
allow if {
      ^^ @keyword.control.conditional
    input.user == "a"
    ^^^^^ @variable.builtin
          ^^^^ @variable.other.member
               ^^ @operator
                  ^^^ @string
    not deny
    ^^^ @keyword.operator
        ^^^^ @variable
    some i in input.xs
    ^^^^ @keyword.control.repeat
         ^ @variable
           ^^ @keyword.operator
    x := [z | z := 1.5]
         ^ @punctuation.bracket
          ^ @variable
            ^ @punctuation.delimiter
                   ^^^ @constant.numeric.float
    count(x) > 0
    ^^^^^ @function.builtin
             ^ @operator
               ^ @constant.numeric.integer
}
deny contains msg if { msg := sprintf("%s", [input.a]) with input as {"a": 1} }
     ^^^^^^^^ @keyword
                              ^^^^^^^ @function.builtin
                                                       ^^^^ @keyword
                                                                      ^^^ @variable.other.member
f(x) := y { y = x + 1 } else := null { true }
^ @function
  ^ @variable.parameter
                ^ @variable.parameter
                  ^ @operator
                        ^^^^ @keyword.control.conditional
                                ^^^^ @constant.builtin
                                       ^^^^ @constant.builtin.boolean
g = true { every v in xs { f(v) } }
^ @function
           ^^^^^ @keyword.control.repeat
                           ^ @function
s = `raw`
    ^^^^^ @string
