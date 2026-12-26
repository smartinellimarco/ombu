module A where
^ @definition.module +9
       ^ @name

-- a
^^^^ @comment.around
^^^^ @comment.inside
data B = C | D Int
^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^ @definition.type
     ^ @name
         ^ @entry.around
         ^ @entry.inside
             ^^^^^ @entry.around
             ^^^^^ @entry.inside

f x y = g x [1, 2]
^ @name
^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^ @function.around
  ^ @parameter.around
  ^ @parameter.inside
    ^ @parameter.around
    ^ @parameter.inside
        ^^^^^^^^^^ @function.inside
             ^ @entry.inside
             ^^ @entry.around
                ^ @entry.around
                ^ @entry.inside

h z = case z of
^ @name
^ @definition.function +2
^ @fold +2
^ @function.around +2
  ^ @parameter.around
  ^ @parameter.inside
      ^ @fold +2
      ^ @function.inside +2
  1 -> 2
  ^^^^^^ @entry.around
  ^^^^^^ @entry.inside
  _ -> 3
  ^^^^^^ @entry.around
  ^^^^^^ @entry.inside
