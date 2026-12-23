# c
^^^ @comment.line
Output demo.gif
^^^^^^ @keyword
       ^^^^^^^^ @string.special.path
Require echo
^^^^^^^ @keyword
        ^^^^ @string.special
Set FontSize 32
^^^ @keyword
    ^^^^^^^^ @variable.other.member
             ^^ @constant.numeric.integer
Set Theme "a"
    ^^^^^ @variable.other.member
          ^^^ @string
Set TypingSpeed 50ms
    ^^^^^^^^^^^ @variable.other.member
                ^^^^ @constant.numeric
Set LoopOffset 50%
                 ^ @type
Type@100ms "b"
^^^^ @keyword
    ^ @operator
Sleep 1s
^^^^^ @keyword
Enter 2
^^^^^ @function.builtin
      ^ @constant.numeric.integer
Ctrl+R
^^^^^^ @function.builtin
Hide
^^^^ @keyword
Env A "b"
^^^ @keyword
    ^ @variable
Source b
^^^^^^ @keyword.control.import
       ^ @string.special.path
