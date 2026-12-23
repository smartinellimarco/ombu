// a
^^^^ @comment.around
^^^^ @comment.inside
module b::c {
^ @class.around +7
^ @definition.module +7
          ^ @name
            ^ @class.inside +7
            ^ @fold +7
    const D: u64 = 1;
    ^^^^^^^^^^^^^^^^^ @definition.constant
          ^ @name
    struct E { f: u8, g: u8 }
    ^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
    ^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.struct
           ^ @name
             ^^^^^^^^^^^^^^^^ @class.inside
               ^^^^^ @entry.around
                  ^^ @entry.inside
                      ^^^^^ @entry.around
                         ^^ @entry.inside
    #[test]
    fun h(i: u8, j: u8) {
    ^ @definition.function +2
    ^ @function.around +2
    ^ @test.around +2
        ^ @name
          ^^^^^ @parameter.inside
          ^^^^^^ @parameter.around
                 ^^^^^ @parameter.around
                 ^^^^^ @parameter.inside
                        ^ @fold +2
                        ^ @function.inside +2
                        ^ @test.inside +2
        k(i, E { f: 1, g: 2 });
          ^ @parameter.inside
          ^^ @parameter.around
             ^^^^^^^^^^^^^^^^ @parameter.around
             ^^^^^^^^^^^^^^^^ @parameter.inside
                 ^^^^ @entry.around
                    ^ @entry.inside
                       ^^^^ @entry.around
                          ^ @entry.inside
    }
}
