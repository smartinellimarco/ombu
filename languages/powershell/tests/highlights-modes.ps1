npm install @foo/bar --save-dev $x/y "$a"b [ -1
^^^ @function
    ^^^^^^^ @string
            ^^^^^^^^ @string
                     ^^^^^^^^^^ @string
                                ^^ @variable
                                  ^^ @string
                                     ^ @string
                                      ^^ @variable
                                        ^^ @string
                                           ^ @string
                                             ^^ @constant.numeric.integer
icacls X:\VMS --% /grant Dom\HVAdmin:(CI)(OI)F | foo
^^^^^^ @function
       ^^^^^^ @string
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @string
                                               ^ @operator
                                                 ^^^ @function
7z x a.7z -o"$dir"; 1..3; 20. + 5kb
^^ @function
   ^ @string
     ^^^^ @string
          ^^ @variable.parameter
            ^ @string
             ^^^^ @variable
                 ^ @string
                    ^ @constant.numeric.integer
                     ^^ @operator
                       ^ @constant.numeric.integer
                          ^^^ @constant.numeric.float
                              ^ @operator
                                ^^^ @constant.numeric.integer
$x.Foo[int]($y)[0].Bar; [Foo.Bar[int, string]]::New(1, $z)
^^ @variable
   ^^^ @function.method
       ^^^ @type.builtin
            ^^ @variable
                ^ @constant.numeric.integer
                   ^^^ @variable.other.member
                         ^^^ @namespace
                             ^^^ @type
                                 ^^^ @type.builtin
                                      ^^^^^^ @type.builtin
                                                ^^^ @constructor
                                                    ^ @constant.numeric.integer
                                                       ^^ @variable
${x}?.y ?? "a" ? 'b' : $c
^^^^ @variable
      ^ @variable.other.member
        ^^ @operator
           ^^^ @string
               ^ @operator
                 ^^^ @string
                     ^ @operator
                       ^^ @variable
foo && bar || exit 1
^^^ @function
    ^^ @operator
       ^^^ @function
           ^^ @operator
              ^^^^ @keyword.control.return
                   ^ @constant.numeric.integer
clean
^^^^^ @function
clean { }
^^^^^ @keyword
$x = @"
^^ @variable
   ^ @operator
     ^^ @string
"quoted" $y `n $(foo "a")
^^^^^^^^^ @string
         ^^ @variable
            ^^ @constant.character.escape
                 ^^^ @function
                     ^^^ @string
"@.Trim()
^^ @string
   ^^^^ @function.method
$x -eq 'it''s' -and "a""b"
^^ @variable
   ^^^ @operator
       ^^^ @string
          ^^ @constant.character.escape
            ^^ @string
               ^^^^ @operator
                    ^^ @string
                      ^^ @constant.character.escape
                        ^^ @string
Configuration Web {
^^^^^^^^^^^^^ @keyword.function
              ^^^ @function
    Node "a" {
    ^^^^ @function
         ^^^ @string
        File b {
        ^^^^ @function
             ^ @string
            Ensure = if ($c) { "Present" }
            ^^^^^^ @variable.other.member
                   ^ @operator
                     ^^ @keyword.control.conditional
                         ^^ @variable
                               ^^^^^^^^^ @string
            else { "Absent" }
            ^^^^ @keyword.control.conditional
                   ^^^^^^^^ @string
        }
    }
}
Get-Foo
^^^^^^^ @function
    # a pipe can start a line
    ^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
    | Bar
    ^ @operator
      ^^^ @function
using namespace System.IO
^^^^^ @keyword.control.import
      ^^^^^^^^^ @keyword
                ^^^^^^^^^ @namespace
${a`u{2195}b} = [KeyValuePair[int, string][]]@()
^^^^^^^^^^^^^ @variable
              ^ @operator
                 ^^^^^^^^^^^^ @type
                              ^^^ @type.builtin
                                   ^^^^^^ @type.builtin
