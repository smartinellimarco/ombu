(defn b [c]
^ @definition.function +1
^ @fold +1
^ @function.around +1
 ^^^^ @entry.around
 ^^^^ @entry.inside
      ^ @entry.around
      ^ @entry.inside
      ^ @name
        ^^^ @entry.around
        ^^^ @entry.inside
         ^ @entry.around
         ^ @entry.inside
         ^ @parameter.around
         ^ @parameter.inside
  (e c))
  ^^^^^ @entry.around
  ^^^^^ @entry.inside
  ^^^^^ @function.inside
   ^ @entry.around
   ^ @entry.inside
     ^ @entry.around
     ^ @entry.inside

(defclass d [])
^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^ @definition.class
 ^^^^^^^^ @entry.around
 ^^^^^^^^ @entry.inside
          ^ @entry.around
          ^ @entry.inside
          ^ @name
            ^^ @entry.around
            ^^ @entry.inside
