-- a
^^^^ @comment.around
^^^^ @comment.inside
package body B is
^ @class.around +8
^ @definition.module +8
^ @fold +8
             ^ @name
   type C is record
   ^ @class.around +2
   ^ @definition.type +2
   ^ @class.inside +6
        ^ @name
             ^ @fold +2
      D : Integer;
      ^^^^^^^^^^^^ @class.inside
      ^^^^^^^^^^^^ @entry.around
      ^^^^^^^^^^^^ @entry.inside
   end record;
   function E (F : C; G : C) return C is
   ^ @definition.function +3
   ^ @fold +3
   ^ @function.around +3
            ^ @name
               ^^^^^ @parameter.inside
               ^^^^^^ @parameter.around
                      ^^^^^ @parameter.around
                      ^^^^^ @parameter.inside
   begin
      return H (F, G);
      ^^^^^^^^^^^^^^^^ @function.inside
                ^ @parameter.inside
                ^^ @parameter.around
                   ^ @parameter.around
                   ^ @parameter.inside
   end E;
end B;
