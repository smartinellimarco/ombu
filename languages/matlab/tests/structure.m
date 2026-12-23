function a = b(c, d)
^ @definition.function +2
^ @fold +2
^ @function.around +2
             ^ @name
               ^ @parameter.inside
               ^^ @parameter.around
                  ^ @parameter.around
                  ^ @parameter.inside
    e = [1, 2];
    ^^^^^^^^^^^ @function.inside
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside
end
% f
^^^ @comment.around
^^^ @comment.inside
