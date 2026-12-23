; a
^^^ @comment.around
^^^ @comment.inside
(defun b (c d)
^ @definition.function +1
^ @entry.around +1
^ @entry.inside +1
^ @fold +1
^ @function.around +1
       ^ @name
          ^ @entry.around
          ^ @entry.inside
          ^ @parameter.around
          ^ @parameter.inside
            ^ @entry.around
            ^ @entry.inside
            ^ @parameter.around
            ^ @parameter.inside
  (e c d))
  ^^^^^^^ @function.inside
   ^ @entry.around
   ^ @entry.inside
     ^ @entry.around
     ^ @entry.inside
       ^ @entry.around
       ^ @entry.inside

(defvar f 1)
^^^^^^^^^^^^ @definition.constant
 ^^^^^^ @entry.around
 ^^^^^^ @entry.inside
        ^ @entry.around
        ^ @entry.inside
        ^ @name
          ^ @entry.around
          ^ @entry.inside

(defclass g () ())
^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^ @definition.class
 ^^^^^^^^ @entry.around
 ^^^^^^^^ @entry.inside
          ^ @entry.around
          ^ @entry.inside
          ^ @name
            ^^ @entry.around
            ^^ @entry.inside
               ^^ @entry.around
               ^^ @entry.inside
