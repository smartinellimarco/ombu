macro make {
^^^^^ @keyword.function
      ^^^^ @function.macro
  ($name:ident) => {
   ^^^^^ @variable.parameter
         ^^^^^ @type
                ^^ @operator
    impl $one of Two<$name> {}
    ^^^^ @keyword.storage.type
         ^^^^ @variable.parameter
              ^^ @keyword
                 ^^^ @type
                     ^^^^^ @variable.parameter
    fn $name() -> felt252 { array![] }
    ^^ @keyword.function
       ^^^^^ @variable.parameter
               ^^ @operator
                  ^^^^^^^ @type.builtin
                            ^^^^^^ @function.macro
  };
}
fn use_them() { expose!(let a = 1;); assert_eq!(a, 1, "b"); }
^^ @keyword.function
   ^^^^^^^^ @function
                ^^^^^^^ @function.macro
                        ^^^ @keyword.storage.type
                            ^ @variable
                              ^ @operator
                                ^ @constant.numeric.integer
                                     ^^^^^^^^^^ @function.macro
                                                ^ @variable
                                                   ^ @constant.numeric.integer
                                                      ^^^ @string
