REM old notes
^^^ @comment.line
    ^^^ @comment.line
        ^^^^^ @comment.line
Sub Main()
^^^ @keyword.function
    ^^^^ @function
    a% = &hFF : b$ = "x" : c! = 1.5e3
    ^ @variable
     ^ @variable
       ^ @operator
         ^^^^ @constant.numeric.integer
                ^^ @variable
                     ^^^ @string
                           ^ @variable
                            ^ @variable
                                ^^^^^ @constant.numeric.float
    d = 1 << 2 ^ 3
    ^ @variable
        ^ @constant.numeric.integer
          ^^ @operator
             ^ @constant.numeric.integer
               ^ @operator
                 ^ @constant.numeric.integer
    dim grid[3, 4]
    ^^^ @keyword
        ^^^^ @variable
                ^ @constant.numeric.integer
    If a% > 1 d = b() - 1
    ^^ @keyword.control.conditional
          ^ @operator
                  ^ @function
                      ^ @operator
    IF a% = 1 THEN b() ELSE c()
    ^^ @keyword.control.conditional
              ^^^^ @keyword.control.conditional
                       ^^^^ @keyword.control.conditional
                            ^ @function
    if a%
    ^^ @keyword.control.conditional
        stop
        ^^^^ @keyword
    elseif c!
    ^^^^^^ @keyword.control.conditional
        end
        ^^^ @keyword
    endif
    ^^^^^ @keyword.control.conditional
    print "a"; b "c" d
    ^^^^^ @keyword
          ^^^ @string
               ^ @variable
                 ^^^ @string
    ?"total", a%
    ^ @keyword
     ^^^^^^^ @string
    top:
    ^^^ @label
    goto top
    ^^^^ @keyword
    for i = 1 to 3 : print i : next
    ^^^ @keyword.control.repeat
        ^ @variable
              ^^ @keyword.control.repeat
                               ^^^^ @keyword.control.repeat
    x = node@name
    ^ @variable
        ^^^^ @variable
            ^ @operator
             ^^^^ @attribute
    b = node?.go(1)?[2]
              ^^ @function.method
                   ^ @punctuation.bracket
    rows = [{ a: 1 }
    ^^^^ @variable
              ^ @variable.other.member
        { b: 2 }]
          ^ @variable.other.member
    #error not ready yet
    ^ @keyword.directive
     ^^^^^ @keyword.directive
           ^^^ @string
               ^^^^^ @string
                     ^^^ @string
    return
    ^^^^^^ @keyword.control.return
End Sub
^^^ @keyword.function
