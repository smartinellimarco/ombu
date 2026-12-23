# c
^^^ @comment.line
use str
^^^ @keyword.control.import
    ^^^ @namespace
use ./lib/a b
    ^^^^^^^ @string.special.path
            ^ @namespace
var x = (+ 1 2.5)
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
           ^ @constant.numeric.integer
             ^^^ @constant.numeric.float
set x = 'q'
^^^ @keyword
        ^^^ @string
fn f {|a @rest &opt=1| echo "a" $a $rest; return }
^^ @keyword.function
   ^ @function
      ^ @punctuation.bracket
       ^ @variable.parameter
         ^ @operator
          ^^^^ @variable.parameter
               ^ @operator
                ^^^ @variable.parameter
                       ^^^^ @function.builtin
                                ^ @punctuation.special
                                 ^ @variable.parameter
                                          ^^^^^^ @keyword.control.return
if (eq $x 1) { put a } elif $true { nop } else { fail z }
^^ @keyword.control.conditional
    ^^ @function.builtin
               ^^^ @function.builtin
                   ^ @string
                       ^^^^ @keyword.control.conditional
                             ^^^^ @constant.builtin.boolean
                                    ^^^ @function.builtin
                                          ^^^^ @keyword.control.conditional
                                                 ^^^^ @keyword.control.exception
for i [a b] { break }
^^^ @keyword.control.repeat
    ^ @variable
              ^^^^^ @keyword.control.repeat
while $false { continue }
^^^^^ @keyword.control.repeat
               ^^^^^^^^ @keyword.control.repeat
try { e } catch e { f } finally { g }
^^^ @keyword.control.exception
          ^^^^^ @keyword.control.exception
                ^ @variable
                        ^^^^^^^ @keyword.control.exception
var m = [&k=v]
          ^ @variable.other.member
ls -la | grep a > /dev/null
^^ @function
   ^^^ @variable.parameter
       ^ @operator
                ^ @operator
                  ^^^^^^^^^ @string.special.path
del x
^^^ @keyword
echo *.go $pwd $f~
     ^ @operator
           ^^^ @variable.builtin
                ^^ @function
