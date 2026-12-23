;; a
^^^^ @comment.around
^^^^ @comment.inside
(defun b (c d)
^ @definition.function +1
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
  (e c [1 2]))
  ^^^^^^^^^^^ @function.inside
   ^ @entry.around
   ^ @entry.inside
     ^ @entry.around
     ^ @entry.inside
       ^^^^^ @entry.around
       ^^^^^ @entry.inside
        ^ @entry.around
        ^ @entry.inside
          ^ @entry.around
          ^ @entry.inside

(defvar f 1)
^^^^^^^^^^^^ @definition.constant
        ^ @name
