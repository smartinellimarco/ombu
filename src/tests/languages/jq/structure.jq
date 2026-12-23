# a
^^^ @comment.around
^^^ @comment.inside
def b(c; $d): {e: 1, f: c};
^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
    ^ @name
      ^ @parameter.around
      ^ @parameter.inside
         ^^ @parameter.around
         ^^ @parameter.inside
              ^^^^^^^^^^^^ @function.inside
               ^^^^ @entry.around
                  ^ @entry.inside
                     ^^^^ @entry.around
                        ^ @entry.inside
b(1; 2)
