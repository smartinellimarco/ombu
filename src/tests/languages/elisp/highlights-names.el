;; a
^^^^ @comment.line
(require 'seq)
 ^^^^^^^ @keyword.control.import
(defun run (a &optional b)
 ^^^^^ @keyword.function
       ^^^ @function
            ^ @variable.parameter
              ^^^^^^^^^ @variable.builtin
  "doc"
  ^^^^^ @comment.block.documentation
  (interactive)
   ^^^^^^^^^^^ @keyword
  (let ((x 10))
   ^^^ @keyword
           ^^ @constant.numeric.integer
    (if t (message "a" x) (go ?a nil))
     ^^ @keyword.control.conditional
        ^ @constant.builtin
           ^^^^^^^ @function.builtin
                   ^^^ @string
                           ^^ @function
                              ^^ @constant.character
                                 ^^^ @constant.builtin
    (setq x (+ x 1.5))
     ^^^^ @keyword
             ^ @operator
                 ^^^ @constant.numeric.float
    (when a (mapcar #'car '(1 2)))))
     ^^^^ @keyword.control.conditional
          ^ @variable.parameter
             ^^^^^^ @function.builtin
                    ^^ @operator
                          ^ @operator
(defvar v 1 "doc")
 ^^^^^^ @keyword.storage.type
        ^ @variable
            ^^^^^ @comment.block.documentation
(lambda (z) `(a ,z) :key)
 ^^^^^^ @keyword.function
         ^ @variable.parameter
            ^ @operator
                ^ @operator
                    ^^^^ @string.special.symbol
(unless a)
 ^^^^^^ @keyword.control.conditional
