switch -regex ($a) {
    "^a+$" { "b" }
     ^^^^ @regex
#            ^^^ !@regex
}
Write-Host "a"
# <- !@regex
#          ^^^ !@regex
