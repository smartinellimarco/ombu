import re
^^^^^^ @keyword.control.import
       ^^ @namespace

re_test = re.compile(r"^(?P<year>\d{4}) (?P<day>\d) \w\s{,3}$")
^^^^^^^ @variable
        ^ @operator
          ^^ @namespace
             ^^^^^^^ @function.method
                     ^^ @string
                       ^ @operator
                            ^^^^ @label
                                 ^^ @constant.character.escape
                                    ^ @constant.numeric.integer
                                            ^^^ @label
                                                ^^ @constant.character.escape
                                                    ^^^^ @constant.character.escape
                                                          ^ @constant.numeric.integer
                                                            ^ @operator
                                                             ^ @string
re_test = re.compile(
^^^^^^^ @variable
        ^ @operator
          ^^ @namespace
             ^^^^^^^ @function.method
    # comment
    ^^^^^^^^^ @comment.line
    r"^(?P<year>\d{4}){1}"
    ^^ @string
      ^ @operator
           ^^^^ @label
                ^^ @constant.character.escape
                   ^ @constant.numeric.integer
                       ^ @constant.numeric.integer
                         ^ @string
    # comment
    ^^^^^^^^^ @comment.line
    r"(?P<day>\d) \w\s{,3}"
    ^^ @string
          ^^^ @label
              ^^ @constant.character.escape
                  ^^^^ @constant.character.escape
                        ^ @constant.numeric.integer
                          ^ @string
    # comment
    ^^^^^^^^^ @comment.line
)
# interpolation
^^^^^^^^^^^^^^^ @comment.line
print("foo %s bar %d" % ("arg1", 2))
^^^^^ @function.builtin
      ^^^^^ @string
            ^ @type
              ^^^^ @string
                   ^ @type
                    ^ @string
                      ^ @operator
                         ^^^^^^ @string
                                 ^ @constant.numeric.integer
