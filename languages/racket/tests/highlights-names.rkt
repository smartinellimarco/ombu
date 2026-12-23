#lang racket
(require racket/list)
 ^^^^^^^ @keyword.control.import
(struct point (x y))
 ^^^^^^ @keyword.storage.type
        ^^^^^ @type
               ^ @variable.other.member
(define (f a) (match a ['() null]))
 ^^^^^^ @keyword.function
         ^ @function
           ^ @variable.parameter
               ^^^^^ @keyword.control.conditional
                        ^ @operator
                            ^^^^ @constant.builtin
(for/list ([i (in-range 10)]) (displayln "a"))
 ^^^^^^^^ @keyword.control.repeat
               ^^^^^^^^ @function.builtin
                        ^^ @constant.numeric
                               ^^^^^^^^^ @function.builtin
                                         ^^^ @string
