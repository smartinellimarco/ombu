// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
TODO: e
^^^^^^^ @comment.block
INCLUDE a.ink
^^^^^^^ @keyword.control.import
        ^^^^^ @string.special.path
VAR x = 1
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^ @constant.numeric
CONST Y = "a"
^^^^^ @keyword.storage.type
      ^ @constant
          ^^^ @string
LIST l = a, (b), c = 3
^^^^ @keyword.storage.type
     ^ @type.enum
         ^ @type.enum.variant
            ^ @punctuation.bracket
             ^ @type.enum.variant
EXTERNAL f(a)
^^^^^^^^ @keyword.function
         ^ @function
           ^ @variable.parameter
-> knot
^^ @keyword.control
   ^^^^ @label
== knot ==
^^ @markup.heading.1
   ^^^^ @markup.heading.1
Hello {x} world. # tag
      ^ @punctuation.special
       ^ @variable
        ^ @punctuation.special
                 ^^^^^ @attribute
* [Choice] text -> stitch
^ @markup.list.numbered
  ^ @punctuation.bracket
                   ^^^^^^ @label
* (lbl) {x > 1} Another
  ^ @punctuation.bracket
   ^^^ @label
           ^ @operator
+ Sticky
^ @markup.list.numbered
- gather
^ @markup.list.unnumbered
~ temp z = f(1, 2)
^ @keyword.directive
  ^^^^ @keyword.storage.type
           ^ @function
~ x += LIST_COUNT(l)
    ^^ @operator
       ^^^^^^^^^^ @function.builtin
{ x == 1:
        ^ @punctuation.delimiter
  yes
- else:
^ @keyword.control.conditional
  ^^^^ @keyword.control.conditional
  no
}
{shuffle:
 ^^^^^^^ @keyword.control.repeat
- one
^ @keyword.control.repeat
}
{a|b} {&x|y}
  ^ @punctuation.delimiter
       ^ @keyword.control.repeat
<- thread
^^ @keyword.control
   ^^^^^^ @label
Some <> glue
     ^^ @punctuation.special
-> END
   ^^^ @constant.builtin
= stitch
^ @markup.heading.2
  ^^^^^^ @markup.heading.2
-> knot.stitch
   ^^^^ @label
       ^ @punctuation.delimiter
        ^^^^^^ @label
=== function g(ref a) ===
    ^^^^^^^^ @keyword.function
             ^ @function
               ^^^ @keyword.storage.modifier
                   ^ @variable.parameter
~ return a mod true
  ^^^^^^ @keyword.control.return
         ^ @variable.parameter
           ^^^ @keyword.operator
               ^^^^ @constant.builtin.boolean
