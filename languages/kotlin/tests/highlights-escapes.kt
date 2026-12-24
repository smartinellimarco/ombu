val r = Regex("^a\\d\"(b)$")
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^^^ @constructor
              ^ @string
               ^ @operator
                ^ @string
                 ^^^^^ @constant.character.escape
                       ^ @string
                         ^ @operator
                          ^ @string
val s = "a\n\u00e9 $x \$y \q ${z}" + """a\n\"b"""
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^ @string
          ^^^^^^^^ @constant.character.escape
                    ^ @variable
                      ^^ @constant.character.escape
                        ^^^^^ @string
                                 ^ @string
                                   ^ @operator
                                     ^^^^^^^^^^^^ @string
val t = '\n'
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^ @constant.character
         ^^ @constant.character.escape
           ^ @constant.character
