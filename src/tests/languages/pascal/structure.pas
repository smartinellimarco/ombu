unit A;
^ @definition.module +8
     ^ @name
interface
implementation
^ @fold +5
// b
^^^^ @comment.around
^^^^ @comment.inside
function C(D, E: Integer; F: Byte): Byte;
^ @definition.function +3
^ @fold +3
^ @function.around +3
         ^ @name
           ^^^^^^^^^^^^^ @parameter.inside
           ^^^^^^^^^^^^^^ @parameter.around
                          ^^^^^^^ @parameter.around
                          ^^^^^^^ @parameter.inside
begin
^ @fold +2
^ @function.inside +2
  G(D, E);
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
end;
end.
