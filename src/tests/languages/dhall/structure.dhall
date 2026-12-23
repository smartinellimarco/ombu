-- a
^^^^ @comment.around
  ^^ @comment.inside
let b = \(c : Natural) -> c
^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.variable
    ^ @name
        ^^^^^^^^^^^^^^^^^^^ @function.around
          ^ @parameter.around
          ^ @parameter.inside
                          ^ @function.inside
let D = { e : Text }
^^^^^^^^^^^^^^^^^^^^ @definition.variable
    ^ @name
        ^^^^^^^^^^^^ @class.around
          ^^^^^^^^ @entry.around
              ^^^^ @entry.inside
in  { f = b 1, g = [ 1, 2 ] }
      ^^^^^^^ @entry.around
          ^^^ @entry.inside
               ^^^^^^^^^^^^ @entry.around
                   ^^^^^^^^ @entry.inside
                     ^ @entry.inside
                     ^^ @entry.around
                        ^ @entry.around
                        ^ @entry.inside
