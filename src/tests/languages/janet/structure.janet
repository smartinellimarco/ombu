# a
^^^ @comment.around
^^^ @comment.inside
(defn b [c d]
^ @definition.function +1
^ @fold +1
^ @function.around +1
 ^^^^ @entry.around
 ^^^^ @entry.inside
      ^ @entry.around
      ^ @entry.inside
      ^ @name
        ^^^^^ @entry.around
        ^^^^^ @entry.inside
         ^ @entry.around
         ^ @entry.inside
         ^ @parameter.around
         ^ @parameter.inside
           ^ @entry.around
           ^ @entry.inside
           ^ @parameter.around
           ^ @parameter.inside
  (e c [1 2]))
  ^^^^^^^^^^^ @entry.around
  ^^^^^^^^^^^ @entry.inside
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

(def f 1)
^^^^^^^^^ @definition.constant
 ^^^ @entry.around
 ^^^ @entry.inside
     ^ @entry.around
     ^ @entry.inside
     ^ @name
       ^ @entry.around
       ^ @entry.inside
