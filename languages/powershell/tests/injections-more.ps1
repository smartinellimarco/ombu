# TODO
^^^^^^ @comment
$a -match '^a+' -and $b -replace '[a-z]', '[b]'
^^^^^^^^^^^ @powershell
           ^^^ @regex
              ^^^^^^^^^^^^^^^^^^^^ @powershell
                                  ^^^^^ @regex
                                       ^^^^^^^^ @powershell
