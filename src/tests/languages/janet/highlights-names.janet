# a
^^^ @comment.line
(import spork)
 ^^^^^^ @keyword.control.import
(defn- run "doc" [a & b]
 ^^^^^ @keyword.function
       ^^^ @function
                  ^ @variable.parameter
                    ^ @keyword
                      ^ @variable.parameter
  (def x 10)
   ^^^ @keyword.storage.type
       ^ @variable
         ^^ @constant.numeric
  (if true (go :key "a") (+ a 1.5))
   ^^ @keyword.control.conditional
      ^^^^ @constant.builtin.boolean
            ^^ @function
               ^^^^ @string.special.symbol
                    ^^^ @string
                          ^ @operator
                              ^^^ @constant.numeric
  (each i @[1 2] (print nil ~(b ,c ;d) 'e)))
   ^^^^ @keyword.control.repeat
          ^^ @punctuation.bracket
                  ^^^^^ @function.builtin
                        ^^^ @constant.builtin
                            ^ @operator
                                ^ @operator
                                   ^ @operator
                                       ^ @operator
`long`
^^^^^^ @string
