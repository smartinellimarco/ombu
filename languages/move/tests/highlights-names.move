#[test_only]
^^ @punctuation.special
  ^^^^^^^^^ @attribute
           ^ @punctuation.special
module a::b {
^^^^^^ @keyword.storage.type
       ^ @namespace
        ^^ @punctuation.delimiter
          ^ @namespace
    use sui::coin::{Self, Coin as C};
    ^^^ @keyword.control.import
             ^^^^ @namespace
                    ^^^^ @namespace
                          ^^^^ @type
                               ^^ @keyword.control.import
                                  ^ @type
    friend a::c;
    ^^^^^^ @keyword
    const MAX: u64 = 10;
    ^^^^^ @keyword.storage.type
          ^^^ @constant
               ^^^ @type.builtin
                     ^^ @constant.numeric.integer
    /// doc
    ^^^^^^^ @comment.line.documentation
    public struct S<phantom T: store + drop> has key { id: u64, x: vector<u8> }
    ^^^^^^ @keyword.storage.modifier
           ^^^^^^ @keyword.storage.type
                  ^ @type
                   ^ @punctuation.bracket
                    ^^^^^^^ @keyword.storage.modifier
                            ^ @type.parameter
                               ^^^^^ @type.builtin
                                             ^^^ @keyword
                                                       ^^ @variable.other.member
                                                           ^^^ @type.builtin
                                                                   ^^^^^^ @type.builtin
    public enum E { A, B { x: u8 } }
           ^^^^ @keyword.storage.type
                ^ @type
                    ^ @type.enum.variant
    public(package) entry fun f<T>(self: &mut S<T>, n: u64): bool {
    ^^^^^^^^^^^^^^^ @keyword.storage.modifier
                    ^^^^^ @keyword.storage.modifier
                          ^^^ @keyword.function
                              ^ @function
                                ^ @type.parameter
                                   ^^^^ @variable.builtin
                                         ^^^^ @keyword.storage.modifier
                                              ^ @type
                                                ^ @type.parameter
                                                    ^ @variable.parameter
        let mut a = 1u8;
        ^^^ @keyword.storage.type
            ^^^ @keyword.storage.modifier
                ^ @variable
        let S { id, x: y } = s;
                ^^ @variable.other.member
        if (a == n) { return a } else { abort ENope };
        ^^ @keyword.control.conditional
              ^^ @operator
                 ^ @variable.parameter
                      ^^^^^^ @keyword.control.return
                                 ^^^^ @keyword.control.conditional
                                        ^^^^^ @keyword.control.return
                                              ^^^^^ @constant
        while (true) { break };
        ^^^^^ @keyword.control.repeat
               ^^^^ @constant.builtin.boolean
                       ^^^^^ @keyword.control.repeat
        assert!(a > MAX, EBad);
        ^^^^^^ @function.macro
                    ^^^ @constant
        s.x = vector[1];
          ^ @variable.other.member
              ^^^^^^^ @type.builtin
        *&mut a = 3;
        coin::zero<T>(b"x", @0x1);
              ^^^^ @function
                      ^^^^ @string
                            ^^^^ @constant
        s.go();
          ^^ @function.method
        match (e) { E::A => 1, _ => 2 };
        ^^^^^ @keyword.control.conditional
                    ^ @type
                       ^ @type.enum.variant
                         ^^ @operator
                               ^ @variable.builtin
        let z = S { id: 1 };
                ^ @constructor
        'l: loop { break 'l };
        ^^ @label
            ^^^^ @keyword.control.repeat
        |x| x + 1
        ^ @punctuation.bracket
         ^ @variable.parameter
          ^ @punctuation.bracket
            ^ @variable.parameter
    }
    native fun g(): address;
    ^^^^^^ @keyword.storage.modifier
               ^ @function
                    ^^^^^^^ @type.builtin
    macro fun h($x: u8) { $x }
    ^^^^^ @keyword.storage.modifier
                ^ @punctuation.special
                 ^ @variable.parameter
    spec f { ensures result == 1; }
    ^^^^ @keyword
             ^^^^^^^ @keyword
}
// note
^^^^^^^ @comment.line
