::  c
^^^^^ @comment.line
/-  foo
^^ @keyword.control.import
    ^^^ @namespace
|=  [a=@ud b=tape]
^^ @keyword.function
     ^ @variable.parameter
       ^^^ @type.builtin
           ^ @variable.parameter
             ^^^^ @variable.parameter
^-  @ud
^^ @keyword
=/  x  5
^^ @keyword.storage.type
    ^ @variable
       ^ @constant.numeric.integer
?:  =(a b)
^ @keyword.control.conditional
    ^ @operator
      ^ @variable.parameter
  (add x y)
   ^^^ @function
       ^ @variable
|-
^^ @keyword.control.repeat
  $(x +(x))
      ^ @operator
|%
^^ @keyword
++  f  |=(a=@ a)
^^ @keyword.function
    ^ @function
+$  t  [p=@t q=%foo]
^^ @keyword.function
    ^ @type
               ^ @string.special.symbol
                ^^^ @string.special.symbol
--
^^ @keyword
"tape {<a>}"
^^^^^^ @string
      ^ @punctuation.special
          ^ @punctuation.special
