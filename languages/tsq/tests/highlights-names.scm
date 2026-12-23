; inherits: c
^^^^^^^^^^^^^ @keyword.control.import

; a
^^^ @comment.line
(a
^ @punctuation.bracket
 ^ @tag
  b: (c) @d
  ^ @variable.other.member
   ^ @punctuation.delimiter
      ^ @tag
         ^^ @label
  !e
  ^ @operator
   ^ @variable.other.member
  "f"* _
  ^^^ @string
     ^ @operator
       ^ @constant.builtin
  (#eq? @d "g")
   ^ @function.builtin
  (#set! h 1))
         ^ @string.special.symbol
           ^ @constant.numeric
