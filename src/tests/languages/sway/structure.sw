library;

// a
^^^^ @comment.around
^^^^ @comment.inside
struct A {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^ @name
         ^ @class.inside +2
    b: u64,
    ^^^^^^ @entry.around
       ^^^ @entry.inside
}

impl A {
^ @class.around +4
^ @fold +4
       ^ @class.inside +4
       ^ @fold +4
    fn c(d: u64) -> u64 {
    ^ @definition.function +2
    ^ @fold +2
    ^ @function.around +2
       ^ @name
         ^^^^^^ @parameter.around
         ^^^^^^ @parameter.inside
                        ^ @fold +2
                        ^ @function.inside +2
        e(d, 1)
          ^ @parameter.inside
          ^^ @parameter.around
             ^ @parameter.around
             ^ @parameter.inside
    }
}
