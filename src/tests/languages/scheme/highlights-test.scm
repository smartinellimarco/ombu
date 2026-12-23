(import (rnrs))
 ^^^^^^ @keyword.control.import
^ @punctuation.bracket

(define limit 10)
 ^^^^^^ @keyword.function
        ^^^^^ @variable
              ^^ @constant.numeric

(define (add x y)
 ^^^^^^ @keyword.function
         ^^^ @function
  (if (> x 1.5)
   ^^ @keyword.control.conditional
       ^ @operator
           ^^^ @constant.numeric
      (display "a\n")
       ^^^^^^^ @function.builtin
               ^^ @string
                 ^^ @constant.character.escape
      (let ((c #\c)) #t)))
       ^^^ @keyword
               ^^^ @constant.character
                     ^^ @constant.builtin.boolean

(add 'sym `(a ,b))
 ^^^ @function
     ^ @operator
