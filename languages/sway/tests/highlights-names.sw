contract;
^^^^^^^^ @keyword.storage.type
use std::auth::msg_sender;
^^^ @keyword.control.import
    ^^^ @namespace
         ^^^^ @namespace
/// doc
^^^^^^^ @comment.line.documentation
abi Counter {
^^^ @keyword.storage.type
    ^^^^^^^ @type
    #[storage(read)]
    ^^ @punctuation.bracket
      ^^^^^^^ @attribute
    fn count(self) -> u64;
    ^^ @keyword.function
       ^^^^^ @function
             ^^^^ @variable.builtin
                   ^^ @operator
                      ^^^ @type.builtin
}
storage { count: u64 = 0, }
^^^^^^^ @keyword.storage.type
          ^^^^^ @variable.other.member
               ^ @punctuation.delimiter
                     ^ @operator
                       ^ @constant.numeric.integer
configurable { MAX: u64 = 1, }
^^^^^^^^^^^^ @keyword.storage.type
               ^^^ @constant
pub struct P<T> { x: T }
^^^ @keyword.storage.modifier
    ^^^^^^ @keyword.storage.type
           ^ @type
             ^ @type
                  ^ @variable.other.member
enum E { A: () }
^^^^ @keyword.storage.type
         ^ @type.enum.variant
impl Counter for Contract {
^^^^ @keyword.storage.type
     ^^^^^^^ @type
             ^^^ @keyword
                 ^^^^^^^^ @type
    fn count(self) -> u64 {
        let mut a = storage.count.try_read().unwrap_or(true);
        ^^^ @keyword.storage.type
            ^^^ @keyword.storage.modifier.mut
                ^ @variable.mutable
                    ^^^^^^^ @keyword.storage.type
                            ^^^^^ @variable.other.member
                                  ^^^^^^^^ @function.method
                                             ^^^^^^^^^ @function.method
                                                       ^^^^ @constant.builtin.boolean
        while a < 1 { a += P { x: 1 }.x; }
        ^^^^^ @keyword.control.repeat
                ^ @operator
                        ^^ @operator
                           ^ @constructor
                               ^ @variable.other.member
        match a { E::A => "s", _ => Some(1), }
        ^^^^^ @keyword.control.conditional
                  ^ @constant
                     ^ @constant
                       ^^ @operator
                          ^^^ @string
                               ^ @variable.builtin
                                    ^^^^ @type.enum.variant
        if a { return 1; } else { asm(r1: a) { add r1; } }
        ^^ @keyword.control.conditional
               ^^^^^^ @keyword.control.return
                           ^^^^ @keyword.control.conditional
                                  ^^^ @keyword
                                      ^^ @variable.parameter
                                               ^^^ @function.builtin
    }
}
// note
^^^^^^^ @comment
