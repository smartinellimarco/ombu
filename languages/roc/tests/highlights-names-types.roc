interface Match
^^^^^^^^^ @keyword
          ^^^^^ @namespace
    exposes [match]
    ^^^^^^^ @keyword
             ^^^^^ @variable
    imports []
    ^^^^^^^ @keyword

match : Str, Parser * -> Result (List a) [Empty, Missing Str]others
^^^^^ @function
        ^^^ @type.builtin
             ^^^^^^ @type
                    ^ @operator
                      ^^ @operator
                         ^^^^^^ @type
                                 ^^^^ @type.builtin
                                      ^ @type.parameter
                                          ^^^^^ @type.enum.variant
                                                 ^^^^^^^^ @type.enum.variant
                                                         ^^^ @type.builtin
                                                             ^^^^^^ @type.parameter
match = \text, { trim ? Bool.true } ->
^^^^^ @function
      ^ @operator
        ^ @keyword.function
         ^^^^ @variable.parameter
                 ^^^^ @variable.parameter
                      ^ @operator
                        ^^^^ @namespace
                             ^^^^ @variable
                                    ^^ @operator
    names = List.map text .name
    ^^^^^ @variable
          ^ @operator
            ^^^^ @namespace
                 ^^^ @function
                     ^^^^ @variable.parameter
                           ^^^^ @variable.other.member
    -125i8
    ^^^^^^ @constant.numeric.integer

Options : { trim ? Bool, size? : U64 }*
^^^^^^^ @type
            ^^^^ @variable.other.member
                 ^ @operator
                   ^^^^ @type.builtin
                         ^^^^ @variable.other.member
                             ^ @operator
                                 ^^^ @type.builtin
                                      ^ @operator

Cmd a err := {
^^^ @type
    ^ @type.parameter
      ^^^ @type.parameter
          ^^ @operator
    kind : [
    ^^^^ @variable.other.member
        Prepared
        ^^^^^^^^ @type.enum.variant
            {
                name : Str,
                ^^^^ @variable.other.member
                       ^^^ @type.builtin
            },
    ],
}
    implements [Encoding { encode: toBytes }]
    ^^^^^^^^^^ @keyword
                ^^^^^^^^ @type
                           ^^^^^^ @variable.other.member
                                   ^^^^^^^ @variable

pair = { Cmd.combine <-
^^^^ @variable
     ^ @operator
         ^^^ @namespace
             ^^^^^^^ @function
                     ^^ @operator
    name: "\(first) and $(second)",
    ^^^^ @variable.other.member
          ^ @string
             ^^^^^ @variable
                    ^^^^ @string
                          ^^^^^^ @variable
                                 ^ @string
}
