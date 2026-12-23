module a::b;
^^^^^^ @keyword.storage.type
       ^ @namespace
          ^ @namespace

/// c
^^^^^ @comment.line.documentation
#[test(fx = @std)]
  ^^^^ @attribute
       ^^ @attribute
          ^ @operator
            ^^^^ @constant
public(friend) inline fun d<T>(self: &T, `type`: u64): u64 acquires E {
^^^^^^^^^^^^^^ @keyword.storage.modifier
               ^^^^^^ @keyword.storage.modifier
                      ^^^ @keyword.function
                          ^ @function
                            ^ @type.parameter
                               ^^^^ @variable.builtin
                                     ^ @operator
                                      ^ @type.parameter
                                         ^^^^^^ @variable.parameter
                                                 ^^^ @type.builtin
                                                       ^^^ @type.builtin
                                                           ^^^^^^^^ @keyword
                                                                    ^ @type
    for (i in 0..10) { f += i; };
    ^^^ @keyword.control.repeat
         ^ @variable
           ^^ @keyword.control.repeat
              ^ @constant.numeric.integer
               ^^ @operator
                 ^^ @constant.numeric.integer
                       ^ @variable
                         ^^ @operator
                            ^ @variable
    let g = vector<u8>[1, 2];
    ^^^ @keyword.storage.type
        ^ @variable
          ^ @operator
            ^^^^^^^^^ @type.builtin
                       ^ @constant.numeric.integer
                          ^ @constant.numeric.integer
    if (h) { return 1 } else { abort 2 };
    ^^ @keyword.control.conditional
        ^ @variable
             ^^^^^^ @keyword.control.return
                    ^ @constant.numeric.integer
                        ^^^^ @keyword.control.conditional
                               ^^^^^ @keyword.control.return
                                     ^ @constant.numeric.integer
    g.i(|j| j > 0) as u128
    ^ @variable
      ^ @function.method
         ^ @variable.parameter
            ^ @variable.parameter
              ^ @operator
                ^ @constant.numeric.integer
                   ^^ @keyword.operator
                      ^^^^ @type.builtin
}

spec k {
^^^^ @keyword
     ^ @variable
    pragma opaque;
    ^^^^^^ @keyword
           ^^^^^^ @variable
    aborts_if [abstract] false;
    ^^^^^^^^^ @keyword
               ^^^^^^^^ @variable
                         ^^^^^ @constant.builtin.boolean
    ensures forall l: u64 where l > 0: old(m) == l ==> true;
    ^^^^^^^ @keyword
            ^^^^^^ @keyword.operator
                   ^ @variable
                      ^^^ @type.builtin
                          ^^^^^ @keyword
                                ^ @variable
                                  ^ @operator
                                    ^ @constant.numeric.integer
                                       ^^^ @function
                                           ^ @variable
                                              ^^ @operator
                                                 ^ @variable
                                                   ^^^ @operator
                                                       ^^^^ @constant.builtin.boolean
} proof {
  ^^^^^ @keyword
    split n == 1;
    ^^^^^ @keyword
          ^ @variable
            ^^ @operator
               ^ @constant.numeric.integer
    apply o(1);
    ^^^^^ @keyword
          ^ @function
            ^ @constant.numeric.integer
}
