macro_rules! make {
^^^^^^^^^^^^ @function.macro
             ^^^^ @function.macro
    ($($name:ident: $ty:ty),* $(,)?) => {
       ^^^^^ @variable.parameter
             ^^^^^ @type
                    ^^^ @variable.parameter
                        ^^ @type
                            ^ @operator
                                  ^ @operator
                                     ^^ @operator
        impl<$l> Trait<$l> for $ty {
        ^^^^ @keyword.storage.type
             ^^ @variable.parameter
                 ^^^^^ @type
                       ^^ @variable.parameter
                           ^^^ @keyword
                               ^^^ @variable.parameter
            $(fn $name(&self) $(-> $ret)? { self.$name $(.or($x))* })*
              ^^ @keyword.function
                 ^^^^^ @variable.parameter
                       ^ @operator
                        ^^^^ @variable.builtin
                                ^^ @operator
                                   ^^^^ @variable.parameter
                                        ^ @operator
                                            ^^^^ @variable.builtin
                                                 ^^^^^ @variable.parameter
                                                          ^^ @function
                                                             ^^ @variable.parameter
                                                                 ^ @operator
                                                                     ^ @operator
            const ${concat(A, $name)}: u8 = 1;
            ^^^^^ @keyword.storage.modifier
                    ^^^^^^ @function.builtin
                           ^ @constant
                              ^^^^^ @variable.parameter
                                       ^^ @type.builtin
                                          ^ @operator
                                            ^ @constant.numeric.integer
        }
    };
}
fn main() {
^^ @keyword.function
   ^^^^ @function
    quote! {
    ^^^^^^ @function.macro
        impl #generics #path::Trait for #name {
        ^^^^ @keyword.storage.type
             ^^^^^^^^^ @variable.parameter
                       ^^^^^ @variable.parameter
                              ^^^^^ @type
                                    ^^^ @keyword
                                        ^^^^^ @variable.parameter
            type Of = (#(#types,)*);
            ^^^^ @keyword.storage.type
                 ^^ @type
                    ^ @operator
                         ^^^^^^ @variable.parameter
                                 ^ @operator
        }
    };
    select! { a = next() => { let b = 1; }, else => return }
    ^^^^^^^ @function.macro
              ^ @variable
                ^ @operator
                  ^^^^ @function
                         ^^ @operator
                              ^^^ @keyword.storage.type
                                  ^ @variable
                                    ^ @operator
                                      ^ @constant.numeric.integer
                                            ^^^^ @keyword.control.conditional
                                                 ^^ @operator
                                                    ^^^^^^ @keyword.control.return
    matches!(&x, Err(ref e) if e.is_ok());
    ^^^^^^^^ @function.macro
             ^ @operator
              ^ @variable
                 ^^^ @type.enum.variant
                     ^^^ @keyword.storage.modifier
                         ^ @variable
                            ^^ @keyword.control.conditional
                               ^ @variable
                                 ^^^^^ @function
    make! {} *x = 1;
    ^^^^^ @function.macro
             ^ @operator
              ^ @variable
                ^ @operator
                  ^ @constant.numeric.integer
}
