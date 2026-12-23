; a
^^^ @comment.around
^^^ @comment.inside
(fn b [c d]
^ @definition.function +1
^ @fold +1
^ @function.around +1
    ^ @name
       ^ @parameter.around
       ^ @parameter.inside
         ^ @parameter.around
         ^ @parameter.inside
  (e c [1 2]))
  ^^^^^^^^^^^ @function.inside
        ^ @entry.around
        ^ @entry.inside
          ^ @entry.around
          ^ @entry.inside

(local f {:g 1})
^^^^^^^^^^^^^^^^ @definition.constant
       ^ @name
          ^^^^ @entry.around
             ^ @entry.inside
