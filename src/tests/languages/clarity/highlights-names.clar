;; c
^^^^ @comment.line
(impl-trait .a.b)
^ @punctuation.bracket
 ^^^^^^^^^^ @keyword.control.import
             ^ @namespace
              ^ @punctuation.delimiter
               ^ @type
(define-trait my ((get (uint) (response uint uint))))
 ^^^^^^^^^^^^ @keyword.storage.type
              ^^ @type
                   ^^^ @function
                        ^^^^ @type.builtin
                               ^^^^^^^^ @type.builtin
(define-constant ERR (err u1))
 ^^^^^^^^^^^^^^^ @keyword.storage.type
                 ^^^ @constant
                      ^^^ @type.enum.variant
                          ^^ @constant.numeric.integer
(define-data-var n uint u0)
 ^^^^^^^^^^^^^^^ @keyword.storage.type
                 ^ @variable
(define-map m principal { a: uint, b: (string-ascii 10) })
              ^^^^^^^^^ @type.builtin
                        ^ @punctuation.bracket
                          ^ @variable.other.member
                           ^ @punctuation.delimiter
                                 ^ @punctuation.delimiter
                                      ^ @punctuation.bracket
(define-private (f (a uint) (b (optional bool)))
 ^^^^^^^^^^^^^^ @keyword.function
                 ^ @function
                    ^ @variable.parameter
                                ^^^^^^^^ @type.builtin
  (let ((x (+ a u1)) (y -2))
   ^^^ @keyword
         ^ @variable
            ^ @operator
              ^ @variable.parameter
                        ^^ @constant.numeric.integer
    (if (> x u2) (ok x) (err u3))))
     ^^ @keyword.control.conditional
         ^ @operator
           ^ @variable
                  ^^ @type.enum.variant
(define-read-only (g) (map-get? m tx-sender))
                       ^^^^^^^^ @function.builtin
                                  ^^^^^^^^^ @variable.builtin
(define-public (h (r <t>))
                     ^ @punctuation.bracket
                      ^ @type
  (begin
   ^^^^^ @keyword.control
    (asserts! (is-eq tx-sender b) ERR)
     ^^^^^^^^ @keyword.control.exception
               ^^^^^ @function.builtin
                                  ^^^ @constant
    (try! (contract-call? r get u1))
     ^^^^ @keyword.control.exception
           ^^^^^^^^^^^^^^ @function.builtin
                            ^^^ @function
    (match (some 1) v (f v none) false)
     ^^^^^ @keyword.control.conditional
            ^^^^ @type.enum.variant
                       ^ @function
                           ^^^^ @constant.builtin
                                 ^^^^^ @constant.builtin.boolean
    (print { a: "x", b: 0xff })
                ^^^ @string
                        ^^^^ @constant.numeric
    (list 1 (and 2 3))))
     ^^^^ @function.builtin
             ^^^ @keyword.operator
