#!/usr/bin/env nu
^^^^^^^^^^^^^^^^^ @keyword.directive
use std/log *
^^^ @keyword.control.import
    ^^^^^^^ @namespace
            ^ @operator
# doc
^^^^^ @comment.line.documentation
export def "foo bar" [x: int, --all (-a), ...rest: string, y?: any = 1]: nothing -> list<string> {
^^^^^^ @keyword.storage.modifier
       ^^^ @keyword.function
           ^^^^^^^^^ @function
                      ^ @variable.parameter
                       ^ @punctuation.delimiter
                         ^^^ @type.builtin
                              ^^ @variable.parameter
                                ^^^ @variable.parameter
                                      ^ @variable.parameter
                                             ^^^^ @variable.parameter
                                                   ^^^^^^ @type.builtin
                                                           ^ @variable.parameter
                                                                   ^ @operator
                                                                     ^ @constant.numeric
                                                                         ^^^^^^^ @type.builtin
                                                                                 ^^ @operator
                                                                                    ^^^^ @type.builtin
  let a = $x + 1
  ^^^ @keyword
      ^ @variable
          ^ @variable
           ^ @variable.parameter
             ^ @operator
  mut b = [1 true null 10kb]
  ^^^ @keyword
             ^^^^ @constant.builtin.boolean
                  ^^^^ @constant.builtin
                         ^^ @constant.numeric
  if $a > 1 and not $b { ls | where size > 1kb } else { return 1 }
  ^^ @keyword.control.conditional
        ^ @operator
            ^^^ @keyword.operator
                ^^^ @keyword.operator
                         ^^ @function.builtin
                            ^ @operator
                              ^^^^^ @function.builtin
                                    ^^^^ @variable.other.member
                                                 ^^^^ @keyword.control.conditional
                                                        ^^^^^^ @keyword.control.return
  for i in 1..3 { print $"a (1 + 2)\n" }
  ^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
            ^^ @operator
                  ^^^^^ @function.builtin
                          ^^ @string
                            ^ @punctuation.special
                                  ^ @punctuation.special
                                   ^^ @constant.character.escape
  match $a { 1 => "a", _ => 'b' }
  ^^^^^ @keyword.control.conditional
               ^^ @operator
                  ^^^ @string
                       ^ @variable.builtin
  $b.0.name | each {|it| $it.x }
    ^^ @variable.other.member
            ^ @operator
              ^^^^ @function.builtin
                     ^^ @variable.parameter
                          ^^ @variable.parameter
                            ^^ @variable.other.member
  let r = { a: 1, "b": $env.PATH }
            ^ @variable.other.member
                        ^^^ @variable.builtin
  ^git status --short -v
  ^ @operator
   ^^^ @function
       ^^^^^^ @string
                ^^^^^ @variable.parameter
  try { error make {msg: "x"} } catch {|e| }
  ^^^ @keyword.control.exception
        ^^^^^ @keyword.control.exception
                                ^^^^^ @keyword.control.exception
  $a =~ "a+"
     ^^ @operator
         ^ @string.regexp
}
const Q = 1
^^^^^ @keyword.storage.type
      ^ @constant
alias ll = ls -l
^^^^^ @keyword.storage.type
      ^^ @function
              ^ @variable.parameter
module m { }
^^^^^^ @keyword.storage.type
       ^ @namespace
# note
