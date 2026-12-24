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
                        ^^ @label
                           ^^ @label
  meta:
  ^^^^ @markup.heading
    author = "x\n"
    ^^^^^^ @variable.other.member
           ^ @operator
             ^^ @string
               ^^ @constant.character.escape
                 ^ @string
    n = -1
    ^ @variable.other.member
      ^ @operator
        ^ @operator
         ^ @constant.numeric.integer
    b = true
    ^ @variable.other.member
      ^ @operator
        ^^^^ @constant.builtin.boolean
  strings:
  ^^^^^^^ @markup.heading
    $a = "text\x41" wide nocase xor(0x01-0xff) base64("ab")
    ^^ @variable.parameter
       ^ @operator
         ^^^^^ @string
              ^^^^ @constant.character.escape
                  ^ @string
                    ^^^^ @keyword.storage.modifier
                         ^^^^^^ @keyword.storage.modifier
                                ^^^ @keyword.storage.modifier
                                    ^^^^ @constant.numeric.integer
                                        ^ @operator
                                         ^^^^ @constant.numeric.integer
                                               ^^^^^^ @keyword.storage.modifier
                                                      ^^^^ @string
    $b = { E2 ?? 4? ~41 [2-4] [3-] (62 | 63 (64 | ??)) } // e
    ^^ @variable.parameter
       ^ @operator
           ^^ @constant.numeric.integer
              ^^ @operator
                 ^^ @operator
                    ^^^ @constant.numeric.integer
                         ^ @constant.numeric.integer
                          ^ @operator
                           ^ @constant.numeric.integer
                               ^ @constant.numeric.integer
                                ^ @operator
                                    ^^ @constant.numeric.integer
                                       ^ @operator
                                         ^^ @constant.numeric.integer
                                             ^^ @constant.numeric.integer
                                                ^ @operator
                                                  ^^ @operator
                                                         ^^^^ @comment.line
    $c = /ab+c\/[a-z]/is private
    ^^ @variable.parameter
       ^ @operator
         ^^^ @string.regexp
            ^ @operator
             ^ @string.regexp
              ^^ @constant.character.escape
                 ^ @constant.character
                  ^ @operator
                   ^ @constant.character
                     ^ @string.regexp
                      ^^ @keyword.storage.modifier
                         ^^^^^^^ @keyword.storage.modifier
    $ = "x"
    ^ @variable.parameter
      ^ @operator
        ^^^ @string
  condition:
  ^^^^^^^^^ @markup.heading
    all of them and #a > 2 and @a[1] < 10KB and !b != 0x1F and filesize < 1MB and
    ^^^ @keyword.operator
        ^^ @keyword.operator
           ^^^^ @variable.builtin
                ^^^ @keyword.operator
                    ^^ @variable.parameter
                       ^ @operator
                         ^ @constant.numeric.integer
                           ^^^ @keyword.operator
                               ^^ @variable.parameter
                                  ^ @constant.numeric.integer
                                     ^ @operator
                                       ^^ @constant.numeric.integer
                                         ^^ @type
                                            ^^^ @keyword.operator
                                                ^^ @variable.parameter
                                                   ^^ @operator
                                                      ^^^^ @constant.numeric.integer
                                                           ^^^ @keyword.operator
                                                               ^^^^^^^^ @variable.builtin
                                                                        ^ @operator
                                                                          ^ @constant.numeric.integer
                                                                           ^^ @type
                                                                              ^^^ @keyword.operator
    for any of ($a*, $b) : ( $ at pe.entry_point or entrypoint == 0 ) and not B
    ^^^ @keyword.control.repeat
        ^^^ @keyword.operator
            ^^ @keyword.operator
                ^^^ @variable.parameter
                     ^^ @variable.parameter
                             ^ @variable.parameter
                               ^^ @keyword.operator
                                  ^^ @namespace
                                     ^^^^^^^^^^^ @variable.other.member
                                                 ^^ @keyword.operator
                                                    ^^^^^^^^^^ @variable.builtin
                                                               ^^ @operator
                                                                  ^ @constant.numeric.integer
                                                                      ^^^ @keyword.operator
                                                                          ^^^ @keyword.operator
                                                                              ^ @variable
}
rule B {
^^^^ @keyword.storage.type
     ^ @type
  condition:
  ^^^^^^^^^ @markup.heading
    50% of them in (0..100) or 1 of (A, b_*) or any of them at 0
    ^^ @constant.numeric.integer
      ^ @operator
        ^^ @keyword.operator
           ^^^^ @variable.builtin
                ^^ @keyword.operator
                    ^ @constant.numeric.integer
                     ^^ @operator
                       ^^^ @constant.numeric.integer
                            ^^ @keyword.operator
                               ^ @constant.numeric.integer
                                 ^^ @keyword.operator
                                     ^ @type
                                        ^^^ @type
                                             ^^ @keyword.operator
                                                ^^^ @keyword.operator
                                                    ^^ @keyword.operator
                                                       ^^^^ @variable.builtin
                                                            ^^ @keyword.operator
                                                               ^ @constant.numeric.integer
    or for all i, j in (1..#a) : ( uint16be(i + j) & 0xFF == ~2 \ 3.5 )
    ^^ @keyword.operator
       ^^^ @keyword.control.repeat
           ^^^ @keyword.operator
               ^ @variable.parameter
                  ^ @variable.parameter
                    ^^ @keyword.operator
                        ^ @constant.numeric.integer
                         ^^ @operator
                           ^^ @variable.parameter
                                   ^^^^^^^^ @function.builtin
                                            ^ @variable.parameter
                                              ^ @operator
                                                ^ @variable.parameter
                                                   ^ @operator
                                                     ^^^^ @constant.numeric.integer
                                                          ^^ @operator
                                                             ^ @operator
                                                              ^ @constant.numeric.integer
                                                                ^ @operator
                                                                  ^^^ @constant.numeric.float
    or for any s in pe.sections : ( s.name iequals "x" and defined s.a[0] )
    ^^ @keyword.operator
       ^^^ @keyword.control.repeat
           ^^^ @keyword.operator
               ^ @variable.parameter
                 ^^ @keyword.operator
                    ^^ @namespace
                       ^^^^^^^^ @variable.other.member
                                    ^ @variable.parameter
                                      ^^^^ @variable.other.member
                                           ^^^^^^^ @keyword.operator
                                                   ^^^ @string
                                                       ^^^ @keyword.operator
                                                           ^^^^^^^ @keyword.operator
                                                                   ^ @variable.parameter
                                                                     ^ @variable.other.member
                                                                       ^ @constant.numeric.integer
    or pe.imports(/a/i, "b") and with x = 1 : ( x << 2 matches /b/ )
    ^^ @keyword.operator
       ^^ @namespace
          ^^^^^^^ @function.method
                  ^^^ @string.regexp
                     ^ @keyword.storage.modifier
                        ^^^ @string
                             ^^^ @keyword.operator
                                 ^^^^ @keyword.operator
                                      ^ @variable.parameter
                                        ^ @operator
                                          ^ @constant.numeric.integer
                                                ^ @variable.parameter
                                                  ^^ @operator
                                                     ^ @constant.numeric.integer
                                                       ^^^^^^^ @keyword.operator
                                                               ^^^ @string.regexp
}
