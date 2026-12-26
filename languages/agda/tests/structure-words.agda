module A where
^^^^^^^^^^^^^^ @definition.module
       ^ @name

record B {a} (C : Set a) : Set a where
^ @class.around +1
^ @definition.class +1
^ @fold +1
       ^ @name
         ^^^ @parameter.around
         ^^^ @parameter.inside
  constructor c; no-eta-equality; pattern

f = do
^ @fold +3
^ @function.around +3
    ^ @function.inside +1
  g
  where
  g = c
  ^^^^^ @function.around
      ^ @function.inside
