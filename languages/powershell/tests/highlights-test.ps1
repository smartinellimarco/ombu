# A script
^^^^^^^^^^ @comment.line
[int]$limit = 10
 ^^^ @type.builtin
     ^^^^^^ @variable
            ^ @operator
              ^^ @constant.numeric.integer

function Get-Thing {
^^^^^^^^ @keyword.function
         ^^^^^^^^^ @function
    param([string]$Name = "x`n")
    ^^^^^ @keyword
           ^^^^^^ @type.builtin
                  ^^^^^ @variable.parameter
                        ^ @operator
                          ^^ @string
                            ^^ @constant.character.escape
                              ^ @string
    foreach ($i in $items) {
    ^^^^^^^ @keyword.control.repeat
             ^^ @variable
                ^^ @keyword.control.repeat
                   ^^^^^^ @variable
        if ($i -gt 1.5 -and $true) {
        ^^ @keyword.control.conditional
            ^^ @variable
               ^^^ @operator
                   ^^^ @constant.numeric.float
                       ^^^^ @operator
                            ^^^^^ @constant.builtin.boolean
            Write-Host "a" -NoNewline
            ^^^^^^^^^^ @function.builtin
                       ^^^ @string
                           ^^^^^^^^^^ @variable.parameter
        }
    }
    try { $x.Run($null) } catch { throw }
    ^^^ @keyword.control.exception
          ^^ @variable
             ^^^ @function.method
                 ^^^^^ @constant.builtin
                          ^^^^^ @keyword.control.exception
                                  ^^^^^ @keyword.control.exception
    return $this
    ^^^^^^ @keyword.control.return
           ^^^^^ @variable.builtin
}
