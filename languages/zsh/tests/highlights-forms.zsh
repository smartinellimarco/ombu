for a b in $c; { print $a }
^^^ @keyword.control.repeat
    ^ @variable
      ^ @variable
        ^^ @keyword.control.repeat
            ^ @variable
                 ^^^^^ @function.builtin
                        ^ @variable
for x (one two) print $x
^^^ @keyword.control.repeat
    ^ @variable
       ^^^ @string
           ^^^ @string
                ^^^^^ @function.builtin
                       ^ @variable
foreach y (*.c(.N)) z $y; end
^^^^^^^ @keyword.control.repeat
        ^ @variable
           ^^^ @string
              ^^^^ @string.regexp
                    ^ @function
                       ^ @variable
                          ^^^ @keyword.control.repeat
repeat 3 a
^^^^^^ @keyword.control.repeat
       ^ @constant.numeric.integer
         ^ @function
if [[ -n $a ]] { b } elif (( c )) { d } else { e }
^^ @keyword.control.conditional
      ^^ @operator
          ^ @variable
                 ^ @function
                     ^^^^ @keyword.control.conditional
                             ^ @variable
                                    ^ @function
                                        ^^^^ @keyword.control.conditional
                                               ^ @function
while (( i < 3 )) { (( i++ )) }
^^^^^ @keyword.control.repeat
         ^ @variable
           ^ @operator
             ^ @constant.numeric.integer
                       ^ @variable
                        ^^ @operator
case $a in; (b|c*) d;; <1-9>) e;& (*) f;| esac
^^^^ @keyword.control.conditional
      ^ @variable
        ^^ @keyword.control.conditional
             ^ @string
              ^ @operator
               ^^ @string
                   ^ @function
                       ^^^^^ @string
                              ^ @function
                                   ^ @string
                                      ^ @function
                                          ^^^^ @keyword.control.conditional
case $a { b) c;; }
^^^^ @keyword.control.conditional
      ^ @variable
          ^ @string
             ^ @function
{ a } always { b }
  ^ @function
      ^^^^^^ @keyword.control.exception
               ^ @function
coproc a
^^^^^^ @keyword
       ^ @function
() { b $1 } c
     ^ @function
        ^ @variable
function f g { a }
^^^^^^^^ @keyword.function
         ^ @function
           ^ @function
               ^ @function
f() a
^ @function
    ^ @function
a &! b &| c |& d
^ @function
     ^ @function
          ^ @function
            ^^ @operator
               ^ @function
a >! b 2>>| c &>! d
^ @function
  ^^ @operator
     ^ @string.special.path
       ^^^^ @operator
            ^ @string.special.path
              ^^^ @operator
                  ^ @string.special.path
private -a a=(b)
^^^^^^^ @keyword.storage.modifier
        ^^ @variable.parameter
           ^ @variable
            ^ @operator
              ^ @string
integer i=3
^^^^^^^ @keyword.storage.type
        ^ @variable
         ^ @operator
          ^ @constant.numeric.integer
(( i = 16#ff + ##a + #b ))
   ^ @variable
     ^ @operator
       ^^^^^ @constant.numeric.integer
             ^ @operator
               ^^^ @constant.numeric.integer
                   ^ @operator
                     ^ @operator
                      ^ @variable
nocorrect noglob a
^^^^^^^^^ @function.builtin
          ^^^^^^ @variable.parameter
                 ^ @variable.parameter
