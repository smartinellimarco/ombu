module A where
^^^^^^^^^^^^^^ @definition.module
       ^ @name

-- a
^^^^ @comment.around
^^^^ @comment.inside
data B = C | D Int
^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^ @definition.type
     ^ @name
         ^ @definition.constant
         ^ @entry.around
         ^ @entry.inside
         ^ @name
         ^^^^^^^^^ @class.inside
             ^ @name
             ^^^^^ @definition.constant
             ^^^^^ @entry.around
             ^^^^^ @entry.inside

class E a where
^ @class.around +1
^ @definition.interface +1
^ @fold +1
      ^ @name
  e :: a -> Int
  ^ @name
  ^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^ @definition.method

f x y = g x [1, 2]
^ @name
^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^ @function.around
  ^ @parameter.around
  ^ @parameter.inside
    ^ @parameter.around
    ^ @parameter.inside
      ^^^^^^^^^^^^ @function.inside
          ^ @parameter.around
          ^ @parameter.inside
            ^^^^^^ @parameter.around
            ^^^^^^ @parameter.inside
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
    ^ @function.inside +2
      ^ @fold +2
  1 -> 2
  ^^^^^^ @entry.around
    ^^^^ @entry.inside
  _ -> 3
  ^^^^^^ @entry.around
    ^^^^ @entry.inside
