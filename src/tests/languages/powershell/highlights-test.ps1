# A script
[int]$limit = 10
 ^^^ @type.builtin
     ^^^^^^ @variable
            ^ @operator
              ^^ @constant.numeric.integer

function Get-Thing {
^ @keyword.function
         ^^^^^^^^^ @function
    param([string]$Name = "x`n")
           ^^^^^^ @type.builtin
                  ^^^^^ @variable.parameter
    foreach ($i in $items) {
    ^^^^^^^ @keyword.control.repeat
                ^^ @keyword.control.repeat
        if ($i -gt 1.5 -and $true) {
        ^^ @keyword.control.conditional
               ^^^ @operator
                   ^^^ @constant.numeric.float
                            ^^^^^ @constant.builtin.boolean
            Write-Host "a" -NoNewline
            ^^^^^^^^^^ @function.builtin
                       ^^^ @string
                           ^^^^^^^^^^ @variable.parameter
        }
    }
    try { $x.Run($null) } catch { throw }
    ^^^ @keyword.control.exception
             ^^^ @function.method
                 ^^^^^ @constant.builtin
                          ^^^^^ @keyword.control.exception
                                  ^^^^^ @keyword.control.exception
    return $this
    ^^^^^^ @keyword.control.return
}
