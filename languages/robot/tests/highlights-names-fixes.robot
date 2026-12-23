Language: English
^^^^^^^^^ @comment.line
          ^^^^^^^ @comment.line

*** Settings ***
^^^ @markup.heading
    ^^^^^^^^ @markup.heading
Documentation     First line
^^^^^^^^^^^^^ @keyword
                  ^^^^^ @comment.block.documentation
                        ^^^^ @comment.block.documentation
...               second \${line}
^^^ @punctuation.special
                  ^^^^^^ @comment.block.documentation
                         ^^ @constant.character.escape
                           ^^^^^^ @comment.block.documentation
Library           Browser    AS    Web
^^^^^^^ @keyword.control.import
                  ^^^^^^^ @namespace
                             ^^ @keyword.control.import
                                   ^^^ @string
Metadata          Version    ${VERSION}[major].x
^^^^^^^^ @keyword
                  ^^^^^^^ @string
                             ^ @punctuation.special
                              ^ @punctuation.special
                               ^^^^^^^ @variable
                                      ^ @punctuation.special
                                        ^^^^^ @variable.other.member
                                              ^^ @string
Test Tags         smoke
^^^^ @keyword
     ^^^^ @keyword
                  ^^^^^ @string

*** Variables ***
    ^^^^^^^^^ @markup.heading
${PATH}           ${CURDIR}${/}data    # where it is
  ^^^^ @variable
                    ^^^^^^ @variable
                             ^ @variable
                               ^^^^ @string
                                       ^ @comment.line
                                         ^^^^^ @comment.line
                                               ^^ @comment.line
                                                  ^^ @comment.line
@{NAMES} =        Ana    Leo
^^ @punctuation.special
  ^^^^^ @variable
         ^ @operator
                  ^^^ @string
                         ^^^ @string
...               Eva
                  ^^^ @string
&{USER}           name=Ana    age=${42}
^^ @punctuation.special
  ^^^^ @variable
                  ^^^^^^^^ @string
                              ^^^^ @string
                                    ^^ @constant.numeric
${HOME}           %{HOME=/root}#top
  ^^^^ @variable
                  ^^ @punctuation.special
                         ^^^^^ @string
                               ^^^^ @string

# The cases
  ^^^ @comment.line
      ^^^^^ @comment.line
*** Test Cases ***    Expression    Expected
    ^^^^ @markup.heading
         ^^^^^ @markup.heading
                      ^^^^^^^^^^ @string
                                    ^^^^^^^^ @string
Template With \${escaped} And ${NAMES}[0]
^^^^^^^^ @function
         ^^^^ @function
                ^ @function
                 ^^^^^^^ @function
                        ^ @function
                          ^^^ @function
                                       ^ @variable.other.member
    [Template]    Sum Should Be
     ^^^^^^^^ @attribute
                  ^^^ @function.method
                      ^^^^^^ @function.method
                             ^^ @function.method
    [ Tags ]    a b    c
      ^^^^ @attribute
                ^ @string
                  ^ @string
                       ^ @string
    12 + 2    ${14.5}
    ^^ @function.method
       ^ @function.method
         ^ @function.method
                ^^^^ @constant.numeric

Addition    1 + 1    2
^^^^^^^^ @function
            ^ @string
              ^ @string
                     ^ @string
            2 + -3    -1
                ^ @function.method
                 ^ @function.method
                      ^^ @string

IF Is A Name
^^ @function
   ^^ @function
      ^ @function
        ^^^^ @function
    VAR    ${sum}    ${user.orders[0].total}    scope=TEST
    ^^^ @keyword.storage.type
             ^^^ @variable
                       ^^^^ @variable
                            ^^^^^^ @variable.other.member
                                   ^ @constant.numeric
                                      ^^^^^ @variable.other.member
                                                ^^^^^^^^^^ @string
    ${first}    @{rest} =    Get Names    ${{ [n for n in $names if n != 'x'] }}
      ^^^^^ @variable
                  ^^^^ @variable
                             ^^^ @function.method
                                 ^^^^^ @function.method
                                           ^^ @punctuation.special
                                               ^ @variable
                                                 ^^^ @keyword.control.repeat
                                                       ^^ @keyword.control.repeat
                                                           ^^^^^ @variable
                                                                 ^^ @keyword.control.conditional
                                                                      ^^ @operator
                                                                         ^^^ @string
                                                                              ^^ @punctuation.special
    Log    ${SPACE * 4}\n100% of a@b.c    ${items[1:]}    ${obj.get('key', ${None})}
    ^^^ @function.method
             ^^^^^ @variable
                   ^ @operator
                     ^ @constant.numeric
                       ^^ @constant.character.escape
                         ^^^^ @string
                              ^^ @string
                                 ^^^^^ @string
                                            ^^^^^ @variable
                                                  ^ @constant.numeric
                                                            ^^^ @variable
                                                                ^^^ @function.method
                                                                    ^^^^^ @string
                                                                             ^^^^ @constant.builtin
    ${x} =    IF    ${sum} > 1    Get One    ELSE IF    $a    Get Two    ELSE    Get Three
      ^ @variable
              ^^ @keyword.control.conditional
                           ^ @string
                                      ^^^ @function.method
                                             ^^^^ @keyword.control.conditional
                                                        ^^ @string
                                                                  ^^^ @function.method
                                                                                     ^^^^^ @function.method
# the body goes on
  ^^^ @comment.line
      ^^^^ @comment.line
           ^^^^ @comment.line
                ^^ @comment.line
    IF    ${x}[a][${y}] == 'b'    RETURN    ${x}
               ^ @variable.other.member
                    ^ @variable
                        ^^ @string
                           ^^^ @string
                                  ^^^^^^ @keyword.control.return
    WHILE    True    limit=10
    ^^^^^ @keyword.control.repeat
             ^^^^ @string
                     ^^^^^^^^ @string
        BREAK
        ^^^^^ @keyword.control.repeat
    END
    ^^^ @keyword.control.repeat
    GROUP    Some steps
    ^^^^^ @keyword.control
             ^^^^ @string
                  ^^^^^ @string
        No Operation
        ^^ @function.method
           ^^^^^^^^^ @function.method
        ...    ${EMPTY}
                 ^^^^^ @variable
        # between
          ^^^^^^^ @comment.line
        # these
          ^^^^^ @comment.line
        ...    last
               ^^^^ @string
    END
    ^^^ @keyword.control

*** Keywords ***
    ^^^^^^^^ @markup.heading
Pay ${amount:\d{2,3}} To ${who}
^^^ @function
      ^^^^^^ @variable
             ^^^^^^^ @string.regexp
                      ^^ @function
                           ^^^ @variable
    [Arguments]    ${a: int}    ${b}=1    @{others}
     ^^^^^^^^^ @attribute
                     ^ @variable.parameter
                        ^^^ @type
                                  ^ @variable.parameter
                                    ^^ @string
                                            ^^^^^^ @variable.parameter
    TRY
    ^^^ @keyword.control.exception
        Given ${who} Is Rich    \    \u00e9
        ^^^^^ @function.method
                     ^^ @function.method
                        ^^^^ @function.method
                                ^ @constant.character.escape
                                     ^^^^^^ @constant.character.escape
    EXCEPT    Error: *    type=GLOB    AS    ${error}
    ^^^^^^ @keyword.control.exception
              ^^^^^^ @string
                     ^ @string
                          ^^^^^^^^^ @string
                                       ^^ @keyword.control.exception
                                               ^^^^^ @variable
        Fail
        ^^^^ @function.method
    ELSE
    ^^^^ @keyword.control.exception
        Log    TRY:FAIL
               ^^^^^^^^ @string
    FINALLY
    ^^^^^^^ @keyword.control.exception
        Log    ${a}[
                   ^ @string
    END
    ^^^ @keyword.control.exception
    Run Keyword If    ${a}    Log    1    ELSE    Log    2
    ^^^ @function.method
        ^^^^^^^ @function.method
                ^^ @function.method
                              ^^^ @string
    [Teardown]    Close
     ^^^^^^^^ @attribute
                  ^^^^^ @function.method
    Log    ${{ {'a': $a}['a'] + ${b} }}
                ^^^ @string
                      ^ @variable
                              ^ @operator
                                  ^ @variable
    # one
      ^^^ @comment.line

    # two
      ^^^ @comment.line
    # three
      ^^^^^ @comment.line
    Log    ${open
           ^^^^^^ @string
    Log    ${a}#b    # c
               ^^ @string
                       ^ @comment.line

*** Comments ***
    ^^^^^^^^ @markup.heading
Anything goes here
^^^^^^^^ @comment.line
              ^^^^ @comment.line
