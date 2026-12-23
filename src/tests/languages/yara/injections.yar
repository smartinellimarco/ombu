// TODO
   ^^^^ @comment
rule A {
  strings:
    $a = /b+/
           ^ @regex
  condition:
    $a
}
