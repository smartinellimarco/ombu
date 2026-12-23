#!/usr/bin/env bash
^^^^^^^^^^^^^^^^^^^ @keyword.directive
# note
  ^^^^ @comment.line
export PATH="$HOME/bin:${FOO:-default}"
^^^^^^ @keyword.storage.modifier
       ^^^^ @variable.builtin
                       ^ @punctuation.special
                         ^^^ @constant
                              ^^^^^^^ @string
local name="a $name $(ls -l x)" N=3
^^^^^ @keyword.storage.type
      ^^^^ @variable
               ^^^^ @variable
                    ^^ @punctuation.special
                      ^^ @function
                         ^^ @variable.parameter
                             ^ @punctuation.special
                                ^ @constant
                                  ^ @constant.numeric.integer
function build() {
^^^^^^^^ @keyword.function
         ^^^^^ @function
  for f in one two; do
  ^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
           ^^^ @string
                    ^^ @keyword.control.repeat
    [[ -f foo && $f == "x" ]] || continue
          ^^^ @string
              ^^ @operator
                  ^ @variable
                    ^^ @operator
                              ^^ @operator
                                 ^^^^^^^^ @keyword.control.repeat
    echo "$f" > out.txt 2>&1
    ^^^^ @function.builtin
           ^ @variable
              ^ @operator
                ^^^^^^^ @string.special.path
                        ^ @operator
                         ^^ @operator
  done
  case "$1" in
  ^^^^ @keyword.control.conditional
        ^ @punctuation.special
         ^ @variable
    start|stop) build $@ ;;
    ^^^^^ @string.regexp
                ^^^^^ @function
                      ^ @punctuation.special
                       ^ @variable.builtin
  esac
  x=`date`
    ^ @punctuation.special
     ^^^^ @function
         ^ @punctuation.special
  y=$((x ? 1 : 2))
       ^ @variable
         ^ @operator
             ^ @operator
               ^ @constant.numeric.integer
}
true
^^^^ @function.builtin
