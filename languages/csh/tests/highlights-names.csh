#!/bin/tcsh -f
^^^^^^^^^^^^^^ @keyword.directive
# note
^^^^^^ @comment.line
set files = (a.txt "$home/b" `ls *.c`)
^^^ @keyword
    ^^^^^ @variable
          ^ @operator
             ^^^^^ @string
                   ^ @string
                     ^^^^ @variable.builtin
                         ^^^ @string
                              ^^ @function
                                 ^^^ @variable.parameter
set n=$#argv x[1] = 2
^^^ @keyword
    ^ @variable
     ^ @operator
       ^ @operator
        ^^^^ @variable.builtin
             ^ @variable
               ^ @constant.numeric.integer
                  ^ @operator
                    ^ @constant.numeric.integer
setenv PATH ${PATH}:/usr/local/bin
^^^^^^ @keyword
       ^^^^ @variable.builtin
              ^^^^ @variable.builtin
                   ^^^^^^^^^^^^^^^ @string
@ total += $n * 2 - 1
^ @keyword
  ^^^^^ @variable
        ^^ @operator
            ^ @variable
              ^ @operator
                ^ @constant.numeric.integer
                  ^ @operator
                    ^ @constant.numeric.integer
if ($n == 0 || ! -e $files[1]:h) goto usage
^^ @keyword.control.conditional
     ^ @variable
       ^^ @operator
          ^ @constant.numeric.integer
            ^^ @operator
               ^ @operator
                 ^^ @operator
                     ^^^^^ @variable
                           ^ @constant.numeric.integer
                             ^^ @function.method
                                 ^^^^ @keyword.control
                                      ^^^^^ @label
if ("$1" =~ -h* && { grep -q x $1 }) then
^^ @keyword.control.conditional
    ^ @string
      ^ @variable.builtin
       ^ @string
         ^^ @operator
            ^^^ @string
                ^^ @operator
                     ^^^^ @function
                          ^^ @variable.parameter
                             ^ @variable.parameter
                                ^ @variable.builtin
                                     ^^^^ @keyword.control.conditional
  echo "bad $1:t" 'it'\''s' > /dev/null
  ^^^^ @function.builtin
       ^^^^^ @string
             ^ @variable.builtin
              ^^ @function.method
                ^ @string
                  ^^^^ @string
                      ^^ @constant.character.escape
                        ^^^ @string
                            ^^ @operator
                              ^^^^^^^^^ @string.special.path
else if ! $?DEBUG then
^^^^ @keyword.control.conditional
     ^^ @keyword.control.conditional
        ^ @operator
           ^ @operator
            ^^^^^ @constant
                  ^^^^ @keyword.control.conditional
  exit 1
  ^^^^ @keyword.control.return
       ^ @constant.numeric.integer
endif
^^^^^ @keyword.control.conditional
foreach f ($files[2-])
^^^^^^^ @keyword.control.repeat
        ^ @variable
            ^^^^^ @variable
  cat $f |& sort -u >>& $f:r.log
  ^^^ @function
       ^ @variable
         ^^ @operator
            ^^^^ @function
                 ^^ @variable.parameter
                    ^^^^ @operator
                         ^ @variable
                          ^^ @function.method
                            ^^^^ @string
end
^^^ @keyword.control.repeat
switch ($1)
^^^^^^ @keyword.control.conditional
         ^ @variable.builtin
  case "-v":
  ^^^^ @keyword.control.conditional
       ^^^^ @string
  case --verbose:
  ^^^^ @keyword.control.conditional
       ^^^^^^^^^ @string
    source x.csh
    ^^^^^^ @function.builtin
           ^^^^^ @variable.parameter
    breaksw
    ^^^^^^^ @keyword.control.conditional
  default:
  ^^^^^^^^ @keyword.control.conditional
    break
    ^^^^^ @keyword.control.repeat
endsw
^^^^^ @keyword.control.conditional
alias ll ls -l
^^^^^ @keyword
      ^^ @function
usage:
^^^^^ @label
cat << EOF
^^^ @function
    ^^ @operator
       ^^^ @label
Usage: $0 \$x
^^^^^^^ @string
        ^ @variable.builtin
          ^^ @constant.character.escape
            ^ @string
EOF
^^^ @label
