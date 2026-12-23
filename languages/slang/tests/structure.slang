// a
^^^^ @comment.around
^^^^ @comment.inside
struct B { int c; };
^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^ @definition.struct
       ^ @name
         ^^^^^^^^^^ @class.inside
float d(int e, int f) { return g(e, f); }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
      ^ @name
      ^^^^^^^^^^^^^^^ @definition.function
        ^^^^^ @parameter.inside
        ^^^^^^ @parameter.around
               ^^^^^ @parameter.around
               ^^^^^ @parameter.inside
                      ^^^^^^^^^^^^^^^^^^^ @function.inside
                                 ^ @parameter.inside
                                 ^^ @parameter.around
                                    ^ @parameter.around
                                    ^ @parameter.inside
interface H { int i(); }
^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^^ @definition.interface
          ^ @name
            ^^^^^^^^^^^^ @class.inside
                  ^ @name
                  ^^^ @definition.function
