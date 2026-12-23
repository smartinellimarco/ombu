structure A (b : Nat) where
^ @class.around +2
^ @definition.type +2
^ @fold +2
          ^ @name
            ^^^^^^^^^ @parameter.around
            ^^^^^^^^^ @parameter.inside
  c : Nat := 1
  ^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^ @entry.around
             ^ @entry.inside

def d (e : Nat) : Nat := [e, 1]
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
    ^ @name
      ^^^^^^^^^ @parameter.around
      ^^^^^^^^^ @parameter.inside
                         ^^^^^^ @function.inside
                          ^ @entry.inside
                          ^^ @entry.around
                             ^ @entry.around
                             ^ @entry.inside
