// a
^^^^ @comment.around
^^^^ @comment.inside
kernel void b(global int *c, int d) {
^ @fold +2
^ @function.around +2
            ^ @name
            ^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
              ^^^^^^^^^^^^^ @parameter.inside
              ^^^^^^^^^^^^^^ @parameter.around
                             ^^^^^ @parameter.around
                             ^^^^^ @parameter.inside
                                    ^ @function.inside +2
  e(d, 1);
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
}
struct F { int g; };
^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^ @definition.struct
       ^ @name
         ^^^^^^^^^^ @class.inside
