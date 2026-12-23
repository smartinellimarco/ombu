$( c $)
^^^^^^^ @comment.block
$[ a.mm $]
^^ @keyword.control.import
   ^^^^ @string.special.path
$c -> wff |- $.
^^ @keyword.storage.type
   ^^ @constant
      ^^^ @constant
             ^^ @punctuation.delimiter
$v p q $.
^^ @keyword.storage.type
   ^ @variable
${
^^ @punctuation.bracket
  wp $f wff p $.
  ^^ @label
     ^^ @keyword.storage.type
        ^^^ @type.builtin
            ^ @variable
  min $e |- p $.
  ^^^ @label
      ^^ @keyword.storage.type
  mp $a |- q $.
  ^^ @function
     ^^ @keyword.function
        ^^ @type.builtin
           ^ @variable
$}
^^ @punctuation.bracket
th $p |- q $= wp min mp $.
^^ @function
   ^^ @keyword.function
           ^^ @keyword.operator
              ^^ @function
th2 $p |- q $= ( a b ) ABC? $.
               ^ @punctuation.bracket
                   ^ @function
                       ^^^^ @string.special
