#lang racket/base
^^^^^^ @keyword.control.import
      ^^^^^^^^^^^ @namespace
(define here #<<END
 ^^^^^^ @keyword.function
        ^^^^ @variable
             ^^^^^^ @string
one
^^^ @string
END
^^^ @string
  )
(define pattern #rx"a+")
 ^^^^^^ @keyword.function
        ^^^^^^^ @variable
                ^^^^^^^ @string.regexp
(define bytes #"one")
 ^^^^^^ @keyword.function
        ^^^^^ @variable
              ^^^^^^ @string
(define table #hash((a . 1)))
 ^^^^^^ @keyword.function
        ^^^^^ @variable
                     ^ @function
                         ^ @constant.numeric
(define name 'one)
 ^^^^^^ @keyword.function
        ^^^^ @variable
             ^ @operator
              ^^^ @string.special.symbol
(string-prefix? "a" "b")
 ^^^^^^^^^^^^^^ @function.builtin
                ^^^ @string
                    ^^^ @string
(call-with-output-file "a" write)
 ^^^^^^^^^^^^^^^^^^^^^ @function.builtin
                       ^^^ @string
                           ^^^^^ @variable
(with-handlers ([exn:fail? void]) (raise 'one))
 ^^^^^^^^^^^^^ @keyword
                 ^^^^^^^^^ @function.builtin
                           ^^^^ @constant.builtin
                                   ^^^^^ @keyword.control.exception
                                         ^ @operator
                                          ^^^ @string.special.symbol
{list #:key 1 #\a #t}
 ^^^^ @function.builtin
      ^^^^^ @string.special.symbol
            ^ @constant.numeric
              ^^^ @constant.character
                  ^^ @constant.builtin.boolean
#;(one)
^^ @comment.block
   ^^^ @comment.block
#| two |#
^^^^^^^^^ @comment.block
; three
^^^^^^^ @comment.line
