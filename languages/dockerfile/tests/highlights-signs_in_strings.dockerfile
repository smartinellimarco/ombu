FROM a
^^^^ @keyword
     ^ @type
ENV b="#c $D #e" f='#g'
^^^ @keyword
    ^ @variable
     ^ @operator
      ^^^^ @string
           ^ @variable
             ^^^ @string
                 ^ @variable
                  ^ @operator
                   ^^^^ @string
CMD ["#h", "\"#i"]
^^^ @keyword
     ^^^^ @string
           ^ @string
            ^^ @constant.character.escape
              ^^^ @string
