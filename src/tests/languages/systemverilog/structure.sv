// a
^^^^ @comment.around
^^^^ @comment.inside
module b #(parameter c = 1) (input d, output e);
^ @class.around +5
^ @fold +5
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.module
       ^ @name
           ^^^^^^^^^^^^^^^ @parameter.around
           ^^^^^^^^^^^^^^^ @parameter.inside
                             ^^^^^^^ @parameter.inside
                             ^^^^^^^^ @parameter.around
                                      ^^^^^^^^ @parameter.around
                                      ^^^^^^^^ @parameter.inside
  function int f(int g, int h);
  ^ @function.around +2
  ^ @class.inside +3
           ^ @definition.function +2
           ^ @fold +2
               ^ @name
                 ^^^^^ @parameter.inside
                 ^^^^^^ @parameter.around
                        ^^^^^ @parameter.around
                        ^^^^^ @parameter.inside
    return i(g, h);
    ^^^^^^^^^^^^^^^ @function.inside
             ^ @parameter.inside
             ^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
  endfunction
  j k (.d(d), .e({d, e}));
       ^^^^^ @parameter.inside
       ^^^^^^ @parameter.around
              ^^^^^^^^^^ @parameter.around
              ^^^^^^^^^^ @parameter.inside
                  ^ @entry.inside
                  ^^ @entry.around
                     ^ @entry.around
                     ^ @entry.inside
endmodule
class l;
^ @class.around +2
^ @definition.class +2
^ @fold +2
      ^ @name
  int m;
  ^^^^^^ @class.inside
endclass
