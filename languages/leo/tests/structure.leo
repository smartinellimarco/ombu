import a.aleo;
^ @fold +1
import b.aleo;

// One
^ @comment.around +1
^ @fold +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
program c.aleo {
^ @class.around +14
^ @definition.module +14
        ^^^^^^ @name
               ^ @class.inside +14
               ^ @fold +14
    mapping d: u8 => u8;
    ^^^^^^^^^^^^^^^^^^^^ @definition.variable
            ^ @name

    struct E {
    ^ @class.around +3
    ^ @definition.struct +3
           ^ @name
             ^ @class.inside +3
             ^ @fold +3
        f: u8,
        ^^^^^^ @entry.around
           ^^ @entry.inside
        g: u8,
        ^^^^^^ @entry.around
           ^^ @entry.inside
    }

    const H: u8 = 1u8;
    ^^^^^^^^^^^^^^^^^^ @definition.constant
          ^ @name

    fn i(j: u8, k: u8) -> E {
    ^ @definition.function +3
    ^ @function.around +3
       ^ @name
         ^^^^^ @parameter.inside
         ^^^^^^ @parameter.around
                ^^^^^ @parameter.around
                ^^^^^ @parameter.inside
                            ^ @fold +3
                            ^ @function.inside +3
        const l: u8 = 1u8;
        return m(j, [k, l], E { f: j, g: k });
                 ^ @parameter.inside
                 ^^ @parameter.around
                    ^^^^^^ @parameter.inside
                    ^^^^^^^ @parameter.around
                     ^ @entry.inside
                     ^^ @entry.around
                        ^ @entry.around
                        ^ @entry.inside
                            ^^^^^^^^^^^^^^^^ @parameter.around
                            ^^^^^^^^^^^^^^^^ @parameter.inside
                                ^^^^^ @entry.around
                                   ^ @entry.inside
                                      ^^^^ @entry.around
                                         ^ @entry.inside
    }
}

interface N {
^ @class.around +2
^ @definition.interface +2
          ^ @name
            ^ @class.inside +2
            ^ @fold +2
    fn o();
    ^^^^^^^ @definition.function
    ^^^^^^^ @function.around
       ^ @name
}

@test
^ @definition.function +2
^ @function.around +2
^ @test.around +2
fn p() {
   ^ @name
       ^ @fold +1
       ^ @function.inside +1
       ^ @test.inside +1
}
