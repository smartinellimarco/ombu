fn a(b: u8) {
^^ @keyword.function
   ^ @function
     ^ @variable.parameter
        ^^ @type.builtin
    assert_eq!(foo(b), c::bar(1).baz(2), "{}", d);
    ^^^^^^^^^^ @function.macro
               ^^^ @function
                   ^ @variable
                       ^ @namespace
                          ^^^ @function
                              ^ @constant.numeric.integer
                                 ^^^ @function.method
                                     ^ @constant.numeric.integer
                                         ^ @string
                                            ^ @string
                                               ^ @variable
    println!("{}", format!("{b}"));
    ^^^^^^^^ @function.macro
             ^ @string
                ^ @string
                   ^^^^^^^ @function.macro
                           ^ @string
                             ^ @variable
                               ^ @string
    vec![Some(b), E::F(3), g != h, i::<u8>(4)];
    ^^^^ @function.macro
         ^^^^ @type.enum.variant
              ^ @variable
                  ^ @constant
                     ^ @constructor
                       ^ @constant.numeric.integer
                           ^ @variable
                             ^^ @operator
                                ^ @variable
                                   ^ @function
                                       ^^ @type.builtin
                                           ^ @constant.numeric.integer
}
