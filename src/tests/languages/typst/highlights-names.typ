= Title <intro>
^ @markup.heading.marker
 ^^^^^^ @markup.heading.1
        ^^^^^^^ @label
#set page(width: 10cm, margin: auto)
^ @punctuation.special
 ^^^ @keyword
     ^^^^ @function
          ^^^^^ @variable.parameter
                 ^^ @constant.numeric
                   ^^ @type
                               ^^^^ @constant.builtin
#let f(x, y: 1) = { x + 1 }
 ^^^ @keyword.storage.type
     ^ @function
       ^ @variable.parameter
                ^ @operator
                    ^ @variable.parameter
                      ^ @operator
#let g = it => it
     ^ @function
         ^^ @variable.parameter
            ^^ @operator
               ^^ @variable.parameter
#import "a.typ": foo, bar as baz
 ^^^^^^ @keyword.control.import
                          ^^ @keyword.control.import
Some *bold* and _em_ `raw` text \# @intro https://a.b --
     ^^^^^^ @markup.bold
                ^^^^ @markup.italic
                     ^^^^^ @markup.raw.inline
                                ^^ @constant.character.escape
                                   ^^^^^^ @markup.link.label
                                          ^^^^^^^^^^^ @markup.link.url
                                                      ^^ @constant.character
- item
^ @markup.list.unnumbered
/ Term: def
^ @markup.list.unnumbered
  ^^^^ @markup.bold
      ^ @markup.list.unnumbered
$ x^2 + sum $
^ @punctuation.special
  ^ @variable
   ^ @operator
      ^ @operator
        ^^^ @constant
            ^ @punctuation.special
#if a > 1 and not b { [x] } else { none }
 ^^ @keyword.control.conditional
      ^ @operator
          ^^^ @keyword.operator
              ^^^ @keyword.operator
                            ^^^^ @keyword.control.conditional
                                   ^^^^ @constant.builtin
#for k in d { break }
 ^^^ @keyword.control.repeat
       ^^ @keyword.control.repeat
              ^^^^^ @keyword.control.repeat
#show heading: it => it.body
 ^^^^ @keyword
                        ^^^^ @variable.other.member
#a.b.c(1, ..args)
 ^ @variable
   ^ @variable.other.member
     ^ @function.method
          ^^ @operator
#link("http://x")[y]
      ^^^^^^^^^^ @markup.link.url
                 ^ @punctuation.bracket
                  ^ @markup.link.text
#(a: true, b: "x\n")
  ^ @variable.other.member
     ^^^^ @constant.builtin.boolean
              ^^ @string
#context here()
 ^^^^^^^ @keyword
// note
^^^^^^^ @comment.line
/* note */
^^^^^^^^^^ @comment.block
