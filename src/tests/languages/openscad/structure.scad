// a
^^^^ @comment.around
^^^^ @comment.inside
module b(c, d = 1) {
^ @definition.function +2
^ @function.around +2
       ^ @name
         ^ @parameter.inside
         ^^ @parameter.around
            ^^^^^ @parameter.around
            ^^^^^ @parameter.inside
                   ^ @fold +2
                   ^ @function.inside +2
  e([c, 2]);
    ^^^^^^ @parameter.around
    ^^^^^^ @parameter.inside
     ^ @entry.inside
     ^^ @entry.around
        ^ @entry.around
        ^ @entry.inside
}
function f(g) = g;
^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^ @function.around
         ^ @name
           ^ @parameter.around
           ^ @parameter.inside
                ^ @function.inside
