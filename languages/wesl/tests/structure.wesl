// a
^^^^ @comment.around
^^^^ @comment.inside
fn b(c: d, e: f) {
^ @definition.function +2
^ @function.around +2
   ^ @name
     ^^^^ @parameter.inside
     ^^^^^ @parameter.around
           ^^^^ @parameter.around
           ^^^^ @parameter.inside
                 ^ @fold +2
                 ^ @function.inside +2
  g(h, i);
    ^ @parameter.inside
    ^^ @parameter.around
       ^ @parameter.around
       ^ @parameter.inside
}
struct J { k: l, }
^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^ @definition.struct
       ^ @name
         ^^^^^^^^^ @class.inside
           ^^^^ @entry.around
           ^^^^ @entry.inside
