import credits.aleo;
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^ @namespace

/* The shape of a
^^^^^^^^^^^^^^^^^ @comment.block
   token */
   ^^^^^^^^ @comment.block
interface Holder {
^^^^^^^^^ @keyword.storage.type
          ^^^^^^ @type
    fn total() -> u64;
    ^^ @keyword.function
       ^^^^^ @function
               ^^ @operator
                  ^^^ @type.builtin
    record Token { owner: address, .. }
    ^^^^^^ @keyword.storage.type
           ^^^^^ @type
                   ^^^^^ @variable.other.member
                          ^^^^^^^ @type.builtin
                                   ^^ @operator
}

program bank.aleo: Holder + token.aleo::Reader {
^^^^^^^ @keyword.storage.type
        ^^^^^^^^^ @namespace
                   ^^^^^^ @type
                          ^ @operator
                            ^^^^^^^^^^ @namespace
                                        ^^^^^^ @type
    mapping balances: address => u64;
    ^^^^^^^ @keyword.storage.type
            ^^^^^^^^ @variable
                      ^^^^^^^ @type.builtin
                              ^^ @operator
                                 ^^^ @type.builtin
    storage counts: [u32];
    ^^^^^^^ @keyword.storage.type
            ^^^^^^ @variable
                     ^^^ @type.builtin
    const MAX: u32 = 10u32;
    ^^^^^ @keyword.storage.type
          ^^^ @constant
               ^^^ @type.builtin
                   ^ @operator
                     ^^^^^ @constant.numeric.integer

    record Token {
    ^^^^^^ @keyword.storage.type
           ^^^^^ @type
        private owner: address,
        ^^^^^^^ @keyword.storage.modifier
                ^^^^^ @variable.other.member
                       ^^^^^^^ @type.builtin
        public amount: u64?,
        ^^^^^^ @keyword.storage.modifier
               ^^^^^^ @variable.other.member
                       ^^^ @type.builtin
                          ^ @operator
    }

    @noupgrade
    ^^^^^^^^^^ @attribute
    constructor() {}
    ^^^^^^^^^^^ @keyword.function

    // Moves tokens
    ^^^^^^^^^^^^^^^ @comment.line
    @custom(address = "aleo1qq")
    ^^^^^^^ @attribute
            ^^^^^^^ @variable.parameter
                    ^ @operator
                      ^^^^^^^^^ @string
    export final fn move::[N: u32](public to: address, items: [Point; N]) -> (public Token, Final<Fn(u32) -> bool>) {
    ^^^^^^ @keyword.storage.modifier
           ^^^^^ @keyword.storage.modifier
                 ^^ @keyword.function
                    ^^^^ @function
                           ^ @constant
                              ^^^ @type.builtin
                                   ^^^^^^ @keyword.storage.modifier
                                          ^^ @variable.parameter
                                              ^^^^^^^ @type.builtin
                                                       ^^^^^ @variable.parameter
                                                               ^^^^^ @type
                                                                      ^ @constant
                                                                          ^^ @operator
                                                                              ^^^^^^ @keyword.storage.modifier
                                                                                     ^^^^^ @type
                                                                                            ^^^^^ @type.builtin
                                                                                                  ^^ @type.builtin
                                                                                                     ^^^ @type.builtin
                                                                                                          ^^ @operator
                                                                                                             ^^^^ @type.builtin
        let (first, _): (field, bool) = (1field, !true);
        ^^^ @keyword.storage.type
             ^^^^^ @variable
                    ^ @variable.builtin
                         ^^^^^ @type.builtin
                                ^^^^ @type.builtin
                                      ^ @operator
                                         ^^^^^^ @constant.numeric.integer
                                                 ^ @operator
                                                  ^^^^ @constant.builtin.boolean
        assert_eq(self.caller, to);
        ^^^^^^^^^ @function.builtin
                  ^^^^ @variable.builtin
                       ^^^^^^ @variable.other.member
                               ^^ @variable.parameter
        const HALF: u32 = MAX / 2u32;
        ^^^^^ @keyword.storage.type
              ^^^^ @constant
                    ^^^ @type.builtin
                        ^ @operator
                          ^^^ @constant
                              ^ @operator
                                ^^^^ @constant.numeric.integer
        for i: u32 in 0u32..N {
        ^^^ @keyword.control.repeat
            ^ @variable
               ^^^ @type.builtin
                   ^^ @keyword.control.repeat
                      ^^^^ @constant.numeric.integer
                          ^^ @operator
                            ^ @constant
            first += items[i].x as field;
            ^^^^^ @variable
                  ^^ @operator
                     ^^^^^ @variable.parameter
                           ^ @variable
                              ^ @variable.other.member
                                ^^ @keyword.operator
                                   ^^^^^ @type.builtin
        }
        if block.height >= 5u32 && first.0 == none {
        ^^ @keyword.control.conditional
           ^^^^^ @variable.builtin
                 ^^^^^^ @variable.other.member
                        ^^ @operator
                           ^^^^ @constant.numeric.integer
                                ^^ @operator
                                   ^^^^^ @variable
                                         ^ @variable.other.member
                                           ^^ @operator
                                              ^^^^ @constant.builtin
            return (Token { owner: to, amount, ..base }, final {
            ^^^^^^ @keyword.control.return
                    ^^^^^ @constructor
                            ^^^^^ @variable.other.member
                                   ^^ @variable.parameter
                                       ^^^^^^ @variable.other.member
                                               ^^ @operator
                                                 ^^^^ @variable
                                                         ^^^^^ @keyword.storage.modifier
                balances.set(to, 0u64);
                ^^^^^^^^ @variable
                         ^^^ @function.method
                             ^^ @variable.parameter
                                 ^^^^ @constant.numeric.integer
            });
        } else {
          ^^^^ @keyword.control.conditional
            let base = Matrix::[2u32, u8] { data: [0u8; 4] };
            ^^^ @keyword.storage.type
                ^^^^ @variable
                     ^ @operator
                       ^^^^^^ @constructor
                                ^^^^ @constant.numeric.integer
                                      ^^ @type.builtin
                                            ^^^^ @variable.other.member
                                                   ^^^ @constant.numeric.integer
                                                        ^ @constant.numeric.integer
        }
        let sum = group::GEN * geometry::PI + geometry::area(first) ** 2;
        ^^^ @keyword.storage.type
            ^^^ @variable
                ^ @operator
                  ^^^^^ @type.builtin
                         ^^^ @constant
                             ^ @operator
                               ^^^^^^^^ @namespace
                                         ^^ @constant
                                            ^ @operator
                                              ^^^^^^^^ @namespace
                                                        ^^^^ @function
                                                             ^^^^^ @variable
                                                                    ^^ @operator
                                                                       ^ @constant.numeric.integer
        let hash = BHP256::hash_to_field(credits.aleo::transfer(to));
        ^^^ @keyword.storage.type
            ^^^^ @variable
                 ^ @operator
                   ^^^^^^ @type
                           ^^^^^^^^^^^^^ @function
                                         ^^^^^^^^^^^^ @namespace
                                                       ^^^^^^^^ @function
                                                                ^^ @variable.parameter
        let other = first ? Reader@('token', network.id)::total(1) : _call::[public u64](first);
        ^^^ @keyword.storage.type
            ^^^^^ @variable
                  ^ @operator
                    ^^^^^ @variable
                          ^ @operator
                            ^^^^^^ @type
                                  ^ @operator
                                    ^^^^^^^ @string
                                             ^^^^^^^ @variable.builtin
                                                     ^^ @variable.other.member
                                                          ^^^^^ @function
                                                                ^ @constant.numeric.integer
                                                                   ^ @operator
                                                                     ^^^^^ @function.builtin
                                                                             ^^^^^^ @keyword.storage.modifier
                                                                                    ^^^ @type.builtin
                                                                                         ^^^^^ @variable
        let key: signature = aleo1qnr4dkkvkgfqph0vzc3y6z2eu975wnpz2925ntjccd5cfqxtyu8sta57j8;
        ^^^ @keyword.storage.type
            ^^^ @variable
                 ^^^^^^^^^ @type.builtin
                           ^ @operator
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @constant
    }
}

program old.aleo {
^^^^^^^ @keyword.storage.type
        ^^^^^^^^ @namespace
    async transition pay(amount: u64) -> Future {
    ^^^^^ @keyword.storage.modifier
          ^^^^^^^^^^ @keyword.function
                     ^^^ @function
                         ^^^^^^ @variable.parameter
                                 ^^^ @type.builtin
                                      ^^ @operator
                                         ^^^^^^ @type.builtin
        return finish(amount);
        ^^^^^^ @keyword.control.return
               ^^^^^^ @function
                      ^^^^^^ @variable.parameter
    }

    async function finish(amount: u64) {
    ^^^^^ @keyword.storage.modifier
          ^^^^^^^^ @keyword.function
                   ^^^^^^ @function
                          ^^^^^^ @variable.parameter
                                  ^^^ @type.builtin
        Mapping::set(balances, amount, dyn_value as dyn record);
        ^^^^^^^ @type
                 ^^^ @function
                     ^^^^^^^^ @variable
                               ^^^^^^ @variable.parameter
                                       ^^^^^^^^^ @variable
                                                 ^^ @keyword.operator
                                                    ^^^ @type.builtin
                                                        ^^^^^^ @type.builtin
    }
}
