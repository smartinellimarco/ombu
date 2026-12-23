*** Settings ***
^^^^^^^^^^^^^^^^ @markup.heading
Documentation    Some doc
^^^^^^^^^^^^^ @keyword
                 ^^^^ @comment.block.documentation
Library    SeleniumLibrary    timeout=10
^^^^^^^ @keyword.control.import
           ^^^^^^^^^^^^^^^ @namespace
                              ^^^^^^^^^^ @string
Resource    a.resource
            ^^^^^^^^^^ @string.special.path

*** Variables ***
${URL}    http://a
^^ @punctuation.special
  ^^^ @variable
     ^ @punctuation.special
          ^^^^^^^^ @string

*** Test Cases ***
My Test
^^^^^^^ @function
    [Tags]    a
     ^^^^ @attribute
    Open Browser    ${URL}    chrome
    ^^^^^^^^^^^^ @function.method
                      ^^^ @variable
    ${x} =    Get Text    id:a
        ^^ @operator
              ^^^^^^^^ @function.method
    IF    ${x} == 1
    ^^ @keyword.control.conditional
        Log    a
    ELSE
    ^^^^ @keyword.control.conditional
        Fail
    END
    ^^^ @keyword.control.conditional
    FOR    ${i}    IN RANGE    10
    ^^^ @keyword.control.repeat
                   ^^^^^^^^ @keyword.control.repeat
        CONTINUE
        ^^^^^^^^ @keyword.control.repeat
    END
    ^^^ @keyword.control.repeat

*** Keywords ***
Do ${this}
^^^ @function
    [Arguments]    ${a}    ${b}=1
                     ^ @variable.parameter
    # note
    ^^^^^^ @comment.line
    TRY
    ^^^ @keyword.control.exception
        Log    ${{ 1 + 2 }}
               ^^^ @punctuation.special
    EXCEPT    err
    ^^^^^^ @keyword.control.exception
        Log    x
    END
    ^^^ @keyword.control.exception
    RETURN    ${a}
    ^^^^^^ @keyword.control.return
                ^ @variable.parameter
