; a
^^^ @comment.line
(define-library (a b))
 ^^^^^^^^^^^^^^ @keyword.storage.type
                 ^ @namespace
(import (scheme base))
 ^^^^^^ @keyword.control.import
         ^^^^^^ @namespace
(define (run a b)
 ^^^^^^ @keyword.function
         ^^^ @function
             ^ @variable.parameter
               ^ @variable.parameter
  (let* ((x 10) (y "a"))
   ^^^^ @keyword
          ^ @variable
            ^^ @constant.numeric
                   ^^^ @string
    (if #t (* x y) (go #\a))
     ^^ @keyword.control.conditional
        ^^ @constant.builtin.boolean
            ^ @operator
                    ^^ @function
                       ^^^ @constant.character
    (set! x (car 'sym))))
     ^^^^ @keyword
             ^^^ @function.builtin
                 ^ @operator
                  ^^^ @string.special.symbol
(define f (lambda (z) (+ z 1.5)))
        ^ @function
           ^^^^^^ @keyword.function
                   ^ @variable.parameter
                       ^ @operator
                           ^^^ @constant.numeric
(define v #(1 2))
        ^ @variable
          ^^ @punctuation.bracket
(define-record-type point (make-point x))
 ^^^^^^^^^^^^^^^^^^ @keyword.storage.type
                    ^^^^^ @type
(cond ((and a b) => c) (else `(a ,b ,@c)))
 ^^^^ @keyword.control.conditional
        ^^^ @keyword.operator
                 ^^ @keyword
                        ^^^^ @keyword
                             ^ @operator
                                 ^ @operator
                                    ^^ @operator
#| b |#
^^^^^^^ @comment.block
