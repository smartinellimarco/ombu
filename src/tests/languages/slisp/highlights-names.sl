; c
^^^ @comment.line
(use a (b c))
 ^^^ @keyword.control.import
     ^ @namespace
          ^ @variable
(def foo (a b) "doc" (if (= a b) T nil))
^ @punctuation.bracket
 ^^^ @keyword.function
     ^^^ @function
          ^ @variable.parameter
               ^^^^^ @comment.block.documentation
                      ^^ @keyword.control.conditional
                          ^ @operator
                            ^ @variable.parameter
                                 ^ @constant.builtin.boolean
                                   ^^^ @constant.builtin
(mac m (x) `(progn ,x ,@rest))
 ^^^ @keyword.function
     ^ @function.macro
           ^ @operator
                   ^ @operator
                      ^^ @operator
(val pi 3.14)
 ^^^ @keyword.storage.type
     ^^ @constant
        ^^^^ @constant.numeric
(def f (y) (let ((z 1)) (print "s" z)))
            ^^^ @keyword.storage.type
                  ^ @variable
                         ^^^^^ @function
                               ^^^ @string
(def g (y) (prog (\ (w) (w self)) (h 'x _)))
            ^^^^ @keyword
                  ^ @keyword.function
                     ^ @variable.parameter
                           ^^^^ @variable.builtin
                                   ^ @function
                                     ^ @operator
                                        ^ @variable.builtin
