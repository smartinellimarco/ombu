// a
^^^^ @comment.around
^^^^ @comment.inside
const A = struct {
^ @class.around +6
^ @definition.struct +6
      ^ @name
          ^ @class.inside +6
          ^ @fold +6
    b: u8,
    ^ @name
    ^^^^^ @definition.field
    ^^^^^ @entry.around
    ^^^^^ @entry.inside

    fn c(d: u8, e: u8) void {
    ^ @definition.function +2
    ^ @function.around +2
       ^ @name
         ^^^^^ @parameter.inside
         ^^^^^^ @parameter.around
                ^^^^^ @parameter.around
                ^^^^^ @parameter.inside
                            ^ @fold +2
                            ^ @function.inside +2
        f(1, 2);
          ^ @parameter.inside
          ^^ @parameter.around
             ^ @parameter.around
             ^ @parameter.inside
    }
};

test "g" {
^ @definition.function +2
^ @test.around +2
      ^ @name
         ^ @fold +2
         ^ @test.inside +2
    a();
}
