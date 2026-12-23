pub macro rev_array {
^^^ @keyword.storage.modifier
    ^^^^^ @keyword.function
          ^^^^^^^^^ @function.macro
    ($first:expr, $($rest:expr), *) => {
     ^^^^^^ @variable.parameter
            ^^^^ @type
                    ^^^^^ @variable.parameter
                          ^^^^ @type
                                    ^^ @operator
        {
            let mut arr = $defsite::rev_array![$($rest), *];
            ^^^ @keyword.storage.type
                ^^^ @keyword.storage.modifier.mut
                    ^^^ @variable.mutable
                        ^ @operator
                          ^^^^^^^^ @variable.builtin
                                    ^^^^^^^^^^ @function.macro
                                                 ^^^^^ @variable.parameter
            arr.append($first + 1);
            ^^^ @variable
                ^^^^^^ @function.method
                       ^^^^^^ @variable.parameter
                              ^ @operator
                                ^ @constant.numeric.integer
            arr
            ^^^ @variable
        }
    };
    () => { array![] }
       ^^ @operator
            ^^^^^^ @function.macro
}

fn next<>(x: Option<u8>) -> felt252 {
^^ @keyword.function
   ^^^^ @function
          ^ @variable.parameter
             ^^^^^^ @type.builtin
                    ^^ @type.builtin
                         ^^ @operator
                            ^^^^^^^ @type.builtin
    let Some(a) = x else {
    ^^^ @keyword.storage.type
        ^^^^ @type.enum.variant
             ^ @variable
                ^ @operator
                  ^ @variable.parameter
                    ^^^^ @keyword.control.conditional
        return 'a\x05b'_u8;
        ^^^^^^ @keyword.control.return
               ^^^^^^^^^^^ @string
    };
    if a > 1 && let Some(b) = x && b > 0x1f_u8 {
    ^^ @keyword.control.conditional
       ^ @variable
         ^ @operator
           ^ @constant.numeric.integer
             ^^ @operator
                ^^^ @keyword.storage.type
                    ^^^^ @type.enum.variant
                         ^ @variable
                            ^ @operator
                              ^ @variable.parameter
                                ^^ @operator
                                   ^ @variable
                                     ^ @operator
                                       ^^^^^^^ @constant.numeric.integer
        rev_array![1, 2]
        ^^^^^^^^^^ @function.macro
                   ^ @constant.numeric.integer
                      ^ @constant.numeric.integer
    }
    ByteArray { data: 1 }
    ^^^^^^^^^ @constructor
                ^^^^ @variable.other.member
                      ^ @constant.numeric.integer
}
