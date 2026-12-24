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
                                                ^ @operator
                                                  ^^^ @string
function Get-Foo($a, $b = 1) {
^^^^^^^^ @keyword.function
         ^^^^^^^ @function
                 ^^ @variable.parameter
                     ^^ @variable.parameter
                        ^ @operator
                          ^ @constant.numeric.integer
    begin { }
    ^^^^^ @keyword
    process { $_ | Where-Object { $_.Name -eq 'y' } }
    ^^^^^^^ @keyword
              ^^ @variable.builtin
                 ^ @operator
                   ^^^^^^^^^^^^ @function.builtin
                                  ^^ @variable.builtin
                                     ^^^^ @variable.other.member
                                          ^^^ @operator
                                              ^^^ @string
}
if ($x -and !$b) { return 1 } elseif ($c) { throw "z" } else { break }
^^ @keyword.control.conditional
    ^^ @variable
       ^^^^ @operator
            ^ @operator
             ^^ @variable
                   ^^^^^^ @keyword.control.return
                          ^ @constant.numeric.integer
                              ^^^^^^ @keyword.control.conditional
                                      ^^ @variable
                                            ^^^^^ @keyword.control.exception
                                                  ^^^ @string
                                                        ^^^^ @keyword.control.conditional
                                                               ^^^^^ @keyword.control.repeat
foreach ($i in 1..10) { write-host "a $i $($i.foo)" -ForegroundColor Red }
^^^^^^^ @keyword.control.repeat
         ^^ @variable
            ^^ @keyword.control.repeat
               ^ @constant.numeric.integer
                ^^ @operator
                  ^^ @constant.numeric.integer
                        ^^^^^^^^^^ @function.builtin
                                   ^^^ @string
                                      ^^ @variable
                                           ^^ @variable
                                              ^^^ @variable.other.member
                                                  ^ @string
                                                    ^^^^^^^^^^^^^^^^ @variable.parameter
                                                                     ^^^ @string
try { } catch [System.IO.IOException] { } finally { }
^^^ @keyword.control.exception
        ^^^^^ @keyword.control.exception
               ^^^^^^ @namespace
                      ^^ @namespace
                         ^^^^^^^^^^^ @type
                                          ^^^^^^^ @keyword.control.exception
$h = @{ a = 1; b = @(1.5) }
^^ @variable
   ^ @operator
        ^ @variable.other.member
          ^ @operator
            ^ @constant.numeric.integer
               ^ @variable.other.member
                 ^ @operator
                     ^^^ @constant.numeric.float
$o.Bar($null)
^^ @variable
   ^^^ @function.method
       ^^^^^ @constant.builtin
[Foo]::new()
 ^^^ @type
       ^^^ @constructor
class A : B {
^^^^^ @keyword.storage.type
      ^ @type
          ^ @type
    [string] $p
     ^^^^^^ @type.builtin
             ^^ @variable.other.member
    static [int] $q = 1
    ^^^^^^ @keyword.storage.modifier
            ^^^ @type.builtin
                 ^^ @variable.other.member
                    ^ @operator
                      ^ @constant.numeric.integer
    A([int] $x) { $this.p = $x }
    ^ @constructor
       ^^^ @type.builtin
            ^^ @variable.parameter
                  ^^^^^ @variable.builtin
                        ^ @variable.other.member
                          ^ @operator
                            ^^ @variable.parameter
    [int] M([int] $y) { return $y }
     ^^^ @type.builtin
          ^ @function.method
             ^^^ @type.builtin
                  ^^ @variable.parameter
                        ^^^^^^ @keyword.control.return
                               ^^ @variable.parameter
}
enum E { X; Y = 2 }
^^^^ @keyword.storage.type
     ^ @type
         ^ @type.enum.variant
            ^ @type.enum.variant
              ^ @operator
                ^ @constant.numeric.integer
& "c:/foo.exe" > out.txt
^ @operator
  ^^^^^^^^^^^^ @string
               ^ @operator
                 ^^^^^^^ @string
$env:PATH += ";x"
^^^^^^^^^ @variable.builtin
          ^^ @operator
             ^^^^ @string
