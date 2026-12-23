; a
^^^ @comment.line
(local x (require :a))
 ^^^^^ @keyword.storage.type
       ^ @variable
          ^^^^^^^ @keyword.control.import
                  ^^ @string
(fn run [a ...]
 ^^ @keyword.function
    ^^^ @function
         ^ @variable.parameter
           ^^^ @variable.parameter
  "doc"
  ^^^^^ @comment.block.documentation
  (let [y 10 {:b c} x]
   ^^^ @keyword
          ^^ @constant.numeric
    (if true (print "a" y) (go nil))
     ^^ @keyword.control.conditional
        ^^^^ @constant.builtin.boolean
              ^^^^^ @function.builtin
                    ^^^ @string
                            ^^ @function
                               ^^^ @constant.builtin
    (set y (+ a 1.5))
     ^^^ @keyword
            ^ @operator
                ^^^ @constant.numeric
    (x.foo 1) (x:bar 2) (string.format "%d")
     ^ @variable
      ^ @punctuation.delimiter
       ^^^ @function
                ^ @punctuation.delimiter
                 ^^^ @function.method
                         ^^^^^^ @variable.builtin
                                ^^^^^^ @function
    (each [_ v (ipairs a)] (case v 1 2 (where b (= b 1)) 3))
     ^^^^ @keyword.control.repeat
           ^ @variable
                ^^^^^^ @function.builtin
                            ^^^^ @keyword.control.conditional
                                     ^ @constant.numeric
                                        ^^^^^ @keyword.control.conditional
                                                 ^ @operator
    #(+ $1 1)))
    ^ @keyword.function
        ^^ @variable.builtin
(λ [z] (and z _G))
 ^ @keyword.function
    ^ @variable.parameter
        ^^^ @keyword.operator
              ^^ @variable.builtin
(macro m [p] `(a ,p))
 ^^^^^ @keyword.storage.type
       ^ @function.macro
             ^ @operator
                 ^ @operator
