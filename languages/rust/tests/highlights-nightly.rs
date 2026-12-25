unsafe extern "C" {
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword.storage.modifier
              ^^^ @string
    pub(crate) safe fn cos(x: f64) -> f64;
    ^^^ @keyword.storage.modifier
        ^^^^^ @keyword
               ^^^^ @keyword.storage.modifier
                    ^^ @keyword.function
                       ^^^ @function
                           ^ @variable.parameter
                              ^^^ @type.builtin
                                   ^^ @operator
                                      ^^^ @type.builtin
}
default impl<T> A for B<T> {}
^^^^^^^ @keyword.storage.modifier
        ^^^^ @keyword.storage.type
             ^ @type.parameter
                ^ @type
                  ^^^ @keyword
                      ^ @type
                        ^ @type.parameter
const impl<T: [const] Ord + async Fn(u8) -> u8> C for D<T> {
^^^^^ @keyword.storage.modifier
      ^^^^ @keyword.storage.type
           ^ @type.parameter
               ^^^^^ @keyword.storage.modifier
                      ^^^ @type.builtin
                          ^ @operator
                            ^^^^^ @keyword.storage.modifier
                                  ^^ @type.builtin
                                     ^^ @type.builtin
                                         ^^ @operator
                                            ^^ @type.builtin
                                                ^ @type
                                                  ^^^ @keyword
                                                      ^ @type
                                                        ^ @type.parameter
    default const E: u8 = 1;
    ^^^^^^^ @keyword.storage.modifier
            ^^^^^ @keyword.storage.modifier
                  ^ @constant
                     ^^ @type.builtin
                        ^ @operator
                          ^ @constant.numeric.integer
    final fn f() {}
    ^^^^^ @keyword.storage.modifier
          ^^ @keyword.function
             ^ @function
}
pub impl(self) unsafe auto trait G {}
^^^ @keyword.storage.modifier
    ^^^^ @keyword.storage.modifier
         ^^^^ @variable.builtin
               ^^^^^^ @keyword.storage.modifier
                      ^^^^ @keyword.storage.modifier
                           ^^^^^ @keyword.storage.type
                                 ^ @type
trait H = I + J;
^^^^^ @keyword.storage.type
      ^ @type
        ^ @operator
          ^ @type
            ^ @operator
              ^ @type
gen fn k(l: &pin mut M) {
^^^ @keyword.storage.modifier
    ^^ @keyword.function
       ^ @function
         ^ @variable.parameter
            ^ @keyword.storage.modifier.ref
             ^^^ @keyword.storage.modifier
                 ^^^ @keyword.storage.modifier.mut
                     ^ @type
    super let n = async gen { yield 1; };
    ^^^^^ @keyword
          ^^^ @keyword.storage.type
              ^ @variable
                ^ @operator
                  ^^^^^ @keyword.storage.modifier
                        ^^^ @keyword.control
                              ^^^^^ @keyword.control.return
                                    ^ @constant.numeric.integer
    let o = for<'a> |p: &'a u8| -> &'a u8 { p };
    ^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^^^ @keyword
                ^^ @label
                     ^ @variable.parameter
                        ^ @keyword.storage.modifier.ref
                         ^^ @label
                            ^^ @type.builtin
                                ^^ @operator
                                   ^ @keyword.storage.modifier.ref
                                    ^^ @label
                                       ^^ @type.builtin
                                            ^ @variable
    do yeet Q { .. };
    ^^ @keyword.control.return
       ^^^^ @keyword.control.return
            ^ @constructor
                ^^ @operator
}
struct R { s: u8 = 1 }
^^^^^^ @keyword.storage.type
       ^ @type
           ^ @variable.other.member
              ^^ @type.builtin
                 ^ @operator
                   ^ @constant.numeric.integer
pub macro t($u:expr) { $u }
^^^ @keyword.storage.modifier
    ^^^^^ @function.macro
          ^ @function.macro
            ^^ @variable.parameter
               ^^^^ @type
                       ^^ @variable.parameter
