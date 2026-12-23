module example.com/a // note
^^^^^^ @keyword
       ^^^^^^^^^^^^^ @string.special.url
                     ^^^^^^^ @comment.line
go 1.21
^^ @keyword
   ^^^^ @string.special
toolchain go1.21.0
^^^^^^^^^ @keyword
          ^^^^^^^^ @string.special
require (
^^^^^^^ @keyword
        ^ @punctuation.bracket
	golang.org/x/net v1.2.3 // indirect
 ^^^^^^^^^^^^^^^^ @string.special.url
                  ^^^^^^ @string.special
)
^ @punctuation.bracket
exclude golang.org/x/net v1.2.3
^^^^^^^ @keyword
replace golang.org/x/net v1.2.3 => ../net
^^^^^^^ @keyword
                                ^^ @operator
                                   ^^^^^^ @string.special.path
retract [v1.0.0, v1.9.9]
^^^^^^^ @keyword
        ^ @punctuation.bracket
               ^ @punctuation.delimiter
ignore ./static
^^^^^^ @keyword
       ^^^^^^^^ @string.special.path
tool example.com/tool
^^^^ @keyword
     ^^^^^^^^^^^^^^^^ @string.special.url
