// a
^^^^ @comment.around
^^^^ @comment.inside
struct B {
^ @class.around +2
^ @definition.struct +2
       ^ @name
         ^ @class.inside +2
         ^ @fold +2
    c: f32,
    ^^^^^^ @entry.around
    ^^^^^^ @entry.inside
}

fn d(e: f32) -> f32 {
^ @definition.function +2
^ @function.around +2
   ^ @name
     ^^^^^^ @parameter.around
     ^^^^^^ @parameter.inside
                    ^ @fold +2
                    ^ @function.inside +2
    return f(e, 1.0);
             ^ @parameter.inside
             ^^ @parameter.around
                ^^^ @parameter.around
                ^^^ @parameter.inside
}
