contract;
^^^^^^^^ @keyword.storage.type
storage {
^^^^^^^ @keyword.storage.type
    a in 0x01: u64 = 2,
    ^ @variable.other.member
      ^^ @keyword
         ^^^^ @constant.numeric.integer
               ^^^ @type.builtin
                   ^ @operator
                     ^ @constant.numeric.integer
    names {
    ^^^^^ @namespace
        b: str[N] = c,
        ^ @variable.other.member
           ^^^ @type.builtin
               ^ @constant
                  ^ @operator
                    ^ @variable
    },
}
impl<const N: u64> T for str[N] {
^^^^ @keyword.storage.type
     ^^^^^ @keyword.storage.modifier
           ^ @constant
              ^^^ @type.builtin
                   ^ @type
                     ^^^ @keyword
                         ^^^ @type.builtin
                             ^ @constant
    type A;
    ^^^^ @keyword.storage.type
         ^ @type
    fn d(e: &__slice[T]) -> str[4] {
    ^^ @keyword.function
       ^ @function
         ^ @variable.parameter
            ^ @keyword.storage.modifier.ref
             ^^^^^^^ @type.builtin
                     ^ @type
                         ^^ @operator
                            ^^^ @type.builtin
                                ^ @constant.numeric.integer
        storage::names.b.write(e ** 2);
        ^^^^^^^ @keyword.storage.type
                 ^^^^^ @namespace
                       ^ @variable.other.member
                         ^^^^^ @function.method
                               ^ @variable.parameter
                                 ^^ @operator
                                    ^ @constant.numeric.integer
        storage
        ^^^^^^^ @keyword.storage.type
            .a
             ^ @variable.other.member
            .read();
             ^^^^ @function.method
        if e { panic "why"; }
        ^^ @keyword.control.conditional
           ^ @variable.parameter
               ^^^^^ @keyword.control.exception
                     ^^^^^ @string
        let _ = E::B((panic E::F(1), panic));
        ^^^ @keyword.storage.type
            ^ @variable.builtin
              ^ @operator
                ^ @constant
                   ^ @constructor
                      ^^^^^ @keyword.control.exception
                            ^ @constant
                               ^ @constructor
                                 ^ @constant.numeric.integer
                                     ^^^^^ @keyword.control.exception
        panic
        ^^^^^ @keyword.control.exception
    }
}
