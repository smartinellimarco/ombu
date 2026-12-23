(import os)
 ^^^^^^ @keyword.control.import
(defn run [self a]
 ^^^^ @keyword.function
      ^^^ @function
           ^^^^ @variable.parameter
                ^ @variable.parameter
  (setv x 10)
   ^^^^ @keyword
          ^^ @constant.numeric
  (if True (go "a" a) None))
   ^^ @keyword.control.conditional
      ^^^^ @constant.builtin.boolean
            ^^ @function
               ^^^ @string
                      ^^^^ @constant.builtin
(defclass A [])
 ^^^^^^^^ @keyword.storage.type
          ^ @type
; note
^^^^^^ @comment.line
