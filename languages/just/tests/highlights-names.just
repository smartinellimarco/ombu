set shell := ["bash", "-c"]
^^^ @keyword
    ^^^^^ @variable.other.member
          ^^ @operator
              ^^^^^^ @string
set export := true
    ^^^^^^ @variable.other.member
              ^^^^ @constant.builtin.boolean
export FOO := "bar" / "x\n"
^^^^^^ @keyword.storage.modifier
       ^^^ @variable
              ^^^^^ @string
                    ^ @operator
                        ^^ @constant.character.escape
version := `git describe` + env_var("X")
^^^^^^^ @variable
           ^ @punctuation.special
                          ^ @operator
                            ^^^^^^^ @function.builtin
alias b := build
^^^^^ @keyword
      ^ @function
           ^^^^^ @function
import 'foo.just'
^^^^^^ @keyword.control.import
       ^^^^^^^^^^ @string.special.path
mod bar
^^^ @keyword.control.import
    ^^^ @namespace
double(x) := x + x
^^^^^^ @function
       ^ @variable.parameter
             ^ @variable
[private]
 ^^^^^^^ @attribute
build target *args='x': clean (test version) && after
^^^^^ @function
      ^^^^^^ @variable.parameter
             ^ @operator
              ^^^^ @variable.parameter
                   ^^^ @string
                        ^^^^^ @function
                                    ^^^^^^^ @variable
                                             ^^ @operator
    echo {{target}}
         ^^ @punctuation.special
           ^^^^^^ @variable.parameter
                 ^^ @punctuation.special
@quiet:
^ @operator
    echo hi
a := if b =~ 'x' { 'b' } else { assert(b == 'z', "no") }
     ^^ @keyword.control.conditional
                         ^^^^ @keyword.control.conditional
                                ^^^^^^ @function.builtin
                                         ^^ @operator
# note
^^^^^^ @comment.line
