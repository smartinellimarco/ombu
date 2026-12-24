switch -regex ($a) {
^^^^^^^^^^^^^^^^^^^^ @powershell
    "^a+$" { "b" }
    ^ @powershell
     ^^^^ @regex
         ^^^^^^^^^ @powershell
#            ^^^ !@regex
^^^^^^^^^^^^^^^^^^^^^^^^ @comment
}
^ @powershell
Write-Host "a"
^^^^^^^^^^^^^^ @powershell
# <- !@regex
^^^^^^^^^^^^ @comment
#          ^^^ !@regex
^^^^^^^^^^^^^^^^^^^^^^ @comment
