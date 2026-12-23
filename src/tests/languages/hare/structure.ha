// a
^^^^ @comment.around
^^^^ @comment.inside
type b = struct { c: int, d: int };
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.type
     ^ @name
         ^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
                  ^^^^^^ @entry.around
                  ^^^^^^ @entry.inside
                          ^^^^^^ @entry.around
                          ^^^^^^ @entry.inside
@test fn e(f: int, g: int) void = {
^ @definition.function +2
^ @function.around +2
^ @test.around +2
         ^ @name
           ^^^^^^ @parameter.inside
           ^^^^^^^ @parameter.around
                   ^^^^^^ @parameter.around
                   ^^^^^^ @parameter.inside
                                  ^ @fold +2
                                  ^ @function.inside +2
                                  ^ @test.inside +2
	h(f, [1, 2]);
   ^ @parameter.inside
   ^^ @parameter.around
      ^^^^^^ @parameter.around
      ^^^^^^ @parameter.inside
       ^ @entry.inside
       ^^ @entry.around
          ^ @entry.around
          ^ @entry.inside
};
