#!/usr/bin/env fish
^^^^^^^^^^^^^^^^^^^ @keyword.directive
function foo --description "x" -a a
^^^^^^^^ @keyword.function
         ^^^ @function
             ^^^^^^^^^^^^^ @variable.parameter
                           ^^^ @string
                               ^^ @variable.parameter
    set -l x $argv[1] 2.5
    ^^^ @function.builtin
        ^^ @variable.parameter
              ^^^^ @variable.builtin
                   ^ @constant.numeric.integer
                      ^^^ @constant.numeric.float
    if test $x = 1; and not contains a b
    ^^ @keyword.control.conditional
       ^^^^ @function.builtin
            ^ @variable
             ^ @variable
               ^ @operator
                  ^ @punctuation.delimiter
                    ^^^ @keyword.operator
                        ^^^ @keyword.operator
                            ^^^^^^^^ @function.builtin
        echo "a $x \n" 'b' > /dev/null 2>&1
        ^^^^ @function.builtin
                ^ @variable
                   ^^ @constant.character.escape
                       ^^^ @string
                           ^ @operator
                             ^^^^^^^^^ @string.special.path
                                       ^^^^ @operator
    else if [ -f x ]
    ^^^^ @keyword.control.conditional
         ^^ @keyword.control.conditional
            ^ @punctuation.bracket
              ^^ @operator
                   ^ @punctuation.bracket
        return 1
        ^^^^^^ @keyword.control.return
    else
    ^^^^ @keyword.control.conditional
        break
        ^^^^^ @keyword.control.repeat
    end
    ^^^ @keyword.control.conditional
    for i in (seq 1 10)
    ^^^ @keyword.control.repeat
        ^ @variable
          ^^ @keyword.control.repeat
             ^ @punctuation.special
              ^^^ @function
        continue
        ^^^^^^^^ @keyword.control.repeat
    end
    switch $x
    ^^^^^^ @keyword.control.conditional
        case a
        ^^^^ @keyword.control.conditional
            ls *.txt | grep b &
               ^ @string.special.path
                     ^ @operator
                       ^^^^ @function
                              ^ @operator
    end
    begin
    ^^^^^ @keyword
        a && b || true
          ^^ @operator
               ^^ @operator
                  ^^^^ @constant.builtin.boolean
    end
    echo {a,b} $c[1..2] $PATH
         ^ @punctuation.bracket
           ^ @punctuation.delimiter
                   ^^ @operator
                         ^^^^ @variable.builtin
end
^^^ @keyword.function
# note
^^^^^^ @comment.line
