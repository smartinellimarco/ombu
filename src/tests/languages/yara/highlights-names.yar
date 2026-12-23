import "pe"
^^^^^^ @keyword.control.import
       ^^^^ @namespace
include "a.yar"
^^^^^^^ @keyword.control.import
        ^^^^^^^ @string.special.path
// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
private global rule A : t1 t2 {
^^^^^^^ @keyword.storage.modifier
        ^^^^^^ @keyword.storage.modifier
               ^^^^ @keyword.storage.type
                    ^ @type
                      ^ @punctuation.delimiter
                        ^^ @label
                           ^^ @label
                              ^ @punctuation.bracket
  meta:
  ^^^^ @markup.heading
    author = "x\n"
    ^^^^^^ @variable.other.member
           ^ @operator
             ^^ @string
               ^^ @constant.character.escape
    n = 1
        ^ @constant.numeric.integer
    b = true
        ^^^^ @constant.builtin.boolean
  strings:
  ^^^^^^^ @markup.heading
    $a = 'text' wide nocase
    ^^ @variable
         ^^^^^^ @string
                ^^^^ @keyword.storage.modifier
                     ^^^^^^ @keyword.storage.modifier
    $b = { E2 ?? (62 | 63) }
           ^^ @constant.numeric.integer
              ^ @operator
                  ^^ @constant.numeric.integer
                     ^ @operator
    $c = /ab+c/
          ^^ @string.regexp
  condition:
  ^^^^^^^^^ @markup.heading
    all of them and #$a > 2 and @$a[1] < 10KB and filesize < 1MB and
    ^^^ @keyword.operator
        ^^ @keyword.operator
           ^^^^ @variable.builtin
                ^^^ @keyword.operator
                    ^ @operator
                        ^ @operator
                                ^ @operator
                                           ^^ @type
                                                  ^^^^^^^^ @variable.builtin
    for any of ($a) : ( $b or entrypoint == 0 ) and not A
    ^^^ @keyword.control.repeat
        ^^^ @keyword.operator
                ^^ @variable
                           ^^ @keyword.operator
                              ^^^^^^^^^^ @variable.builtin
                                                    ^^^ @keyword.operator
                                                        ^ @variable
}
