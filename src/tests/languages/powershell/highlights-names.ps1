#Requires -Version 7
^^^^^^^^^^^^^^^^^^^^ @keyword.directive
<# block #>
^^^^^^^^^^^ @comment.block
# line
^^^^^^ @comment.line
param([Parameter(Mandatory=$true)][string]$Name = "x")
^^^^^ @keyword
       ^^^^^^^^^ @attribute
                 ^^^^^^^^^ @variable.parameter
                          ^ @operator
                           ^^^^^ @constant.builtin.boolean
                                   ^^^^^^ @type.builtin
                                          ^^^^^ @variable.parameter
                                                  ^^^ @string
function Get-Foo($a, $b = 1) {
^^^^^^^^ @keyword.function
         ^^^^^^^ @function
                 ^^ @variable.parameter
    begin { }
    ^^^^^ @keyword
    process { $_ | Where-Object { $_.Name -eq 'y' } }
    ^^^^^^^ @keyword
              ^^ @variable.builtin
                 ^ @operator
                   ^^^^^^^^^^^^ @function.builtin
                                     ^^^^ @variable.other.member
                                          ^^^ @operator
                                              ^^^ @string
}
if ($x -and !$b) { return 1 } elseif ($c) { throw "z" } else { break }
^^ @keyword.control.conditional
    ^^ @variable
       ^^^^ @operator
            ^ @operator
                   ^^^^^^ @keyword.control.return
                          ^ @constant.numeric.integer
                              ^^^^^^ @keyword.control.conditional
                                            ^^^^^ @keyword.control.exception
                                                        ^^^^ @keyword.control.conditional
                                                               ^^^^^ @keyword.control.repeat
foreach ($i in 1..10) { write-host "a $i $($i.foo)" -ForegroundColor Red }
^^^^^^^ @keyword.control.repeat
            ^^ @keyword.control.repeat
               ^^^^^ @constant.numeric.integer
                        ^^^^^^^^^^ @function.builtin
                                      ^^ @variable
                                         ^^ @punctuation.special
                                              ^^^ @variable.other.member
                                                 ^ @punctuation.special
                                                    ^^^^^^^^^^^^^^^^ @variable.parameter
                                                                     ^^^ @string
try { } catch [System.IO.IOException] { } finally { }
^^^ @keyword.control.exception
        ^^^^^ @keyword.control.exception
               ^^^^^^ @namespace
                         ^^^^^^^^^^^ @type
                                          ^^^^^^^ @keyword.control.exception
$h = @{ a = 1; b = @(1.5) }
     ^^ @punctuation.special
        ^ @variable.other.member
                   ^^ @punctuation.special
                     ^^^ @constant.numeric.float
                        ^ @punctuation.special
$o.Bar($null)
   ^^^ @function.method
       ^^^^^ @constant.builtin
[Foo]::new()
     ^^ @punctuation.delimiter
       ^^^ @constructor
class A : B {
^^^^^ @keyword.storage.type
      ^ @type
          ^ @type
    [string] $p
             ^^ @variable.other.member
    static [int] $q = 1
    ^^^^^^ @keyword.storage.modifier
            ^^^ @type.builtin
    A([int] $x) { $this.p = $x }
    ^ @constructor
                  ^^^^^ @variable.builtin
                        ^ @variable.other.member
    [int] M([int] $y) { return $y }
          ^ @function.method
                               ^^ @variable.parameter
}
enum E { X; Y = 2 }
^^^^ @keyword.storage.type
     ^ @type
         ^ @type.enum.variant
& "c:/foo.exe" > out.txt
^ @operator
$env:PATH += ";x"
^^^^^^^^^ @variable.builtin
          ^^ @operator
