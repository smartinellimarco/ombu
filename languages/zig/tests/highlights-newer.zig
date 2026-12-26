const A = bitpack struct(u32) {
^^^^^ @keyword.storage.type
      ^ @type
        ^ @operator
          ^^^^^^^ @keyword.storage.modifier
                  ^^^^^^ @keyword.storage.type
                         ^^^ @type.builtin
    async: *const fn () void,
    ^^^^^ @variable.other.member
           ^ @operator
            ^^^^^ @keyword.storage.type
                  ^^ @keyword.function
                        ^^^^ @type.builtin
    err: (B.C || D),
    ^^^ @variable.other.member
          ^ @type
            ^ @type
              ^^ @operator
                 ^ @type
    e: error{F},
    ^ @variable.other.member
       ^^^^^ @keyword.storage.type
             ^ @type.enum.variant
    await,
    ^^^^^ @variable.other.member
};
fn a() void {
^^ @keyword.function
   ^ @function
       ^^^^ @type.builtin
    asm volatile (
    ^^^ @keyword
        ^^^^^^^^ @keyword.storage.modifier
        \\ nop
        ^^^^^^ @string
        : [_] "={rdx}" (-> [*]const A),
           ^ @variable.builtin
              ^^^^^^^^ @string
                            ^ @operator
                              ^^^^^ @keyword.storage.type
                                    ^ @type
        : [b] "{rax}" (c),
           ^ @variable
              ^^^^^^^ @string
                       ^ @variable
          [_] "{rdx}" (d),
           ^ @variable.builtin
              ^^^^^^^ @string
                       ^ @variable
        : .{ .memory = true });
              ^^^^^^ @variable.other.member
                     ^ @operator
                       ^^^^ @constant.builtin.boolean
}
