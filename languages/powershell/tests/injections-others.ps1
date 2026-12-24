'{"a": 1}' | ConvertFrom-Json
^ @powershell
 ^^^^^^^^ @json
         ^^^^^^^^^^^^^^^^^^^^ @powershell
Add-Type @"
^^^^^^^^^^^ @powershell
class A { int b; }
^^^^^^^^^^^^^^^^^^ @c_sharp
"@
^^ @powershell
[regex]::Match($a, "a+$b\d")
^^^^^^^^^^^^^^^^^^^^ @powershell
                    ^^ @regex
                      ^^ @powershell
                        ^^ @regex
                          ^^ @powershell
