;; a
^^^^ @comment.line
(in-package :cl-user)
 ^^^^^^^^^^ @keyword.control.import
            ^ @string.special.symbol
(defpackage :foo (:use :cl))
 ^^^^^^^^^^ @keyword.storage.type
(defun run (a &key (b 10))
 ^^^^^ @keyword.function
       ^^^ @function
            ^ @variable.parameter
              ^^^^ @keyword
                      ^^ @constant.numeric
  (let ((x "a~a"))
   ^^^ @keyword
           ^^ @string
    (if t (format nil x) (go-on #\\a))
     ^^ @keyword.control.conditional
        ^ @constant.builtin
           ^^^^^^ @function.builtin
                          ^^^^^ @function
                                ^^^^ @constant.character
    (setf x (+ a 1.5))
     ^^^^ @keyword
             ^ @operator
                 ^^^ @constant.numeric
    (loop for i in a do (print i))
     ^^^^ @keyword.control.repeat
          ^^^ @keyword.control.repeat
                ^^ @keyword.control.repeat
                     ^^ @keyword.control.repeat
                         ^^^^^ @function.builtin
    (foo:bar 'a `(b ,c ,@d) #'car)))
     ^^^ @namespace
        ^ @punctuation.delimiter
         ^^^ @function
             ^ @operator
                ^ @operator
                    ^ @operator
                       ^^ @operator
                            ^^ @operator
(defvar *v* nil)
 ^^^^^^ @keyword.storage.type
        ^^^ @variable.builtin
            ^^^ @constant.builtin
(defclass point () ())
 ^^^^^^^^ @keyword.storage.type
          ^^^^^ @type
(lambda (z) z)
 ^^^^^^ @keyword.function
         ^ @variable.parameter
#| b |#
^^^^^^^ @comment.block
