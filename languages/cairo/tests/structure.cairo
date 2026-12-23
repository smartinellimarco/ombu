// a
^^^^ @comment.around
^^^^ @comment.inside
struct B {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^ @name
         ^ @class.inside +2
    c: u8,
    ^^^^^ @entry.around
       ^^ @entry.inside
}

fn d(e: u8, f: u8) -> u8 {
^ @definition.function +2
^ @fold +2
^ @function.around +2
   ^ @name
     ^^^^^ @parameter.inside
     ^^^^^^ @parameter.around
            ^^^^^ @parameter.around
            ^^^^^ @parameter.inside
                         ^ @fold +2
                         ^ @function.inside +2
    g(e, f)
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
}
