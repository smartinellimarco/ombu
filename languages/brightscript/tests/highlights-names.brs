' the channel of a town
^ @comment.line
  ^^^ @comment.line
      ^^^^^^^ @comment.line
              ^^ @comment.line
                 ^ @comment.line
                   ^^^^ @comment.line
Library "Roku_Ads.brs"
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^^^^^ @string.special.path
#const debug = false
^ @keyword.directive
 ^^^^^ @keyword.directive
       ^^^^^ @constant
             ^ @operator
               ^^^^^ @constant.builtin.boolean

function Load(url as String, retries = 3 as Integer) as Object
^^^^^^^^ @keyword.function
         ^^^^ @function
              ^^^ @variable.parameter
                  ^^ @keyword.operator
                     ^^^^^^ @type.builtin
                             ^^^^^^^ @variable.parameter
                                       ^ @constant.numeric.integer
                                            ^^^^^^^ @type.builtin
                                                        ^^^^^^ @type.builtin
    m.request = CreateObject("roUrlTransfer")
    ^ @variable.builtin
      ^^^^^^^ @variable.other.member
                ^^^^^^^^^^^^ @function.builtin
                             ^^^^^^^^^^^^^^^ @string
    m.request.SetUrl(url)
              ^^^^^^ @function.method
    ports = [m.port, invalid, 1.5]
    ^^^^^ @variable
               ^^^^ @variable.other.member
                     ^^^^^^^ @constant.builtin
                              ^^^ @constant.numeric.float
    options = { name: "say ""hi""", "size": 2 }
    ^^^^^^^ @variable
                ^^^^ @variable.other.member
                      ^^^^ @string
                           ^^ @constant.character.escape
                             ^^ @string
                                 ^ @string
                                    ^ @variable.other.member
                                     ^^^^ @variable.other.member
                                            ^ @constant.numeric.integer
    total = retries * 2 + 1 - 4 / 2 \ 1
    ^^^^^ @variable
                    ^ @operator
                        ^ @operator
                          ^ @constant.numeric.integer
                            ^ @operator
                              ^ @constant.numeric.integer
                                ^ @operator
                                    ^ @operator
    total += 1
          ^^ @operator
    total -= 1
          ^^ @operator
    total++
         ^^ @operator
    for i = 0 to 10 step 2
    ^^^ @keyword.control.repeat
        ^ @variable
            ^ @constant.numeric.integer
              ^^ @keyword.control.repeat
                 ^^ @constant.numeric.integer
                    ^^^^ @keyword.control.repeat
        if i > 5 and not (total = 3) or i mod 2 <> 0 then
        ^^ @keyword.control.conditional
             ^ @operator
               ^ @constant.numeric.integer
                 ^^^ @keyword.operator
                     ^^^ @keyword.operator
                                     ^^ @keyword.operator
                                          ^^^ @keyword.operator
                                                ^^ @operator
                                                     ^^^^ @keyword.control.conditional
            exit for
            ^^^^ @keyword.control.repeat
        else if i >= 3 then
        ^^^^ @keyword.control.conditional
                  ^^ @operator
            print "three"; i, total
            ^^^^^ @keyword
                  ^^^^^^^ @string
        else
            ? options.name
            ^ @keyword
        end if
        ^^^ @keyword.control.conditional
    end for
    ^^^ @keyword.control.repeat
    for each port in ports
        ^^^^ @keyword.control.repeat
             ^^^^ @variable
                  ^^ @keyword.control.repeat
        if port <= 1 then return port else continue for
                ^^ @operator
                          ^^^^^^ @keyword.control.return
                                           ^^^^^^^^ @keyword.control.repeat
    end for
    while total < 5
    ^^^^^ @keyword.control.repeat
                ^ @operator
        exit while
    end while
    try
    ^^^ @keyword.control.exception
        items = ParseJson(m.request.GetToString())
        ^^^^^ @variable
                ^^^^^^^^^ @function.builtin
                                    ^^^^^^^^^^^ @function.method
        first = items[0]?.title
        ^^^^^ @variable
                          ^^^^^ @variable.other.member
        items["last"].seen = true
              ^^^^^^ @string
                      ^^^^ @variable.other.member
                             ^^^^ @constant.builtin.boolean
    catch problem
    ^^^^^ @keyword.control.exception
          ^^^^^^^ @variable
        throw problem
        ^^^^^ @keyword.control.exception
    end try
    ^^^ @keyword.control.exception
    #if debug
     ^^ @keyword.directive
        LogAll(first)
        ^^^^^^ @function
    #else if release
     ^^^^ @keyword.directive
             ^^^^^^^ @constant
        first = invalid
    #else
        first = Load(url)
    #end if
     ^^^ @keyword.directive
    return items
end function
^^^ @keyword.function

sub Main()
^^^ @keyword.function
    ^^^^ @function
    show = function(row as Dynamic)
    ^^^^ @variable
                    ^^^ @variable.parameter
                           ^^^^^^^ @type.builtin
        row.Show()
            ^^^^ @function.method
    end function
    show(m.top)
           ^^^ @variable.other.member
end sub
