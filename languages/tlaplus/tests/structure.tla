---- MODULE A ----
^ @class.around +6
^ @definition.module +6
^ @fold +6
            ^ @name
\* b
^ @class.inside +4
^^^^ @comment.around
^^^^ @comment.inside
C(d, e) == {d, e}
^ @name
^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^ @function.around
  ^ @parameter.inside
  ^^ @parameter.around
     ^ @parameter.around
     ^ @parameter.inside
           ^^^^^^ @function.inside
            ^ @entry.inside
            ^^ @entry.around
               ^ @entry.around
               ^ @entry.inside

F == IF g THEN h
^ @name
^ @definition.function +1
^ @fold +1
^ @function.around +1
     ^ @fold +1
     ^ @function.inside +1
     ELSE i
====
