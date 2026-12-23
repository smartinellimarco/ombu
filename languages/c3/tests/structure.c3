module a;
^^^^^^^^^ @definition.module
       ^ @name

// a
^^^^ @comment.around
^^^^ @comment.inside
struct Bb {
^ @class.around +2
^ @definition.struct +2
       ^^ @name
          ^ @class.inside +2
          ^ @fold +2
    int c;
    ^^^^^^ @entry.around
    ^^^^^^ @entry.inside
}

fn int d(int e, int f) {
^ @definition.function +2
^ @function.around +2
       ^ @name
         ^^^^^ @parameter.inside
         ^^^^^^ @parameter.around
                ^^^^^ @parameter.around
                ^^^^^ @parameter.inside
                       ^ @fold +2
                       ^ @function.inside +2
    return g(e, 1);
             ^ @parameter.inside
             ^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
}
