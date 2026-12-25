var a = '//b'
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^^^ @string
var c = '#${d}//e\n//f'
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^ @string
            ^ @variable
              ^^^ @string
                 ^^ @constant.character.escape
                   ^^^^ @string
