# A `#` in a string starts no comment
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
a "\$#b=\"${c}\"#"
^ @function
  ^ @string
   ^^ @constant.character.escape
     ^^^ @string
        ^^ @constant.character.escape
            ^ @variable
              ^^ @constant.character.escape
                ^^ @string
