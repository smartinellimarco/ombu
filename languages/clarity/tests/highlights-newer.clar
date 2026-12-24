(use-trait a 'ST000000000000000000002AMW42H.pox-5.b)
 ^^^^^^^^^ @keyword.control.import
           ^ @type
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @namespace
                                            ^^^^^ @namespace
                                                  ^ @type
(define-trait c ((d (<a> (optional <a>)) (response <a> uint))))
 ^^^^^^^^^^^^ @keyword.storage.type
              ^ @type
                  ^ @function
                      ^ @type
                          ^^^^^^^^^ @type.builtin
                                    ^ @type
                                          ^^^^^^^^^ @type.builtin
                                                    ^ @type
                                                       ^^^^ @type.builtin
(define-public (e (f <a>))
 ^^^^^^^^^^^^^ @keyword.function
                ^ @function
                   ^ @variable.parameter
                      ^ @type
  ERR-G)
  ^^^^^ @variable
(define-constant h 0x)
 ^^^^^^^^^^^^^^^ @keyword.storage.type
                 ^ @constant
                   ^^ @constant.numeric
(define-constant i "a\"b")
 ^^^^^^^^^^^^^^^ @keyword.storage.type
                 ^ @constant
                   ^^ @string
                     ^^ @constant.character.escape
                       ^^ @string
(define-constant j u"\u{1F600}")
 ^^^^^^^^^^^^^^^ @keyword.storage.type
                 ^ @constant
                   ^^ @string
                     ^^^^^^^^^ @constant.character.escape
                              ^ @string
(define-private (k-l=m (n (list 2 int)))
 ^^^^^^^^^^^^^^ @keyword.function
                 ^^^^^ @function
                        ^ @variable.parameter
                           ^^^^^^^^^^ @type.builtin
  (fold + (map - n) -1))
   ^^^^ @function.builtin
        ^ @operator
           ^^^ @function.builtin
               ^ @operator
                 ^ @variable.parameter
                    ^^ @constant.numeric.integer
