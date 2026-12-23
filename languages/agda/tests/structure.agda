-- a
^^^^ @comment.around
^^^^ @comment.inside
b : C → C
^ @name
^^^^^^^^^ @definition.function
b = λ d → d
^^^^^^^^^^^ @function.around
    ^^^^^^^ @function.inside
      ^ @parameter.around
      ^ @parameter.inside
record E : Set where
^ @class.around +2
^ @definition.class +2
^ @fold +2
       ^ @name
  field
  ^ @fold +1
    f : C
    ^ @name
    ^^^^^ @definition.field
    ^^^^^ @entry.around
        ^ @entry.inside
