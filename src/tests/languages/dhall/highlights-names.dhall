-- c
^^^^ @comment.line
{- d -}
^^^^^^^ @comment.block
let a = ./b.dhall sha256:0000000000000000000000000000000000000000000000000000000000000000
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^^^^^^^ @string.special.path
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @string.special
let P = https://prelude.dhall-lang.org/v20/package.dhall
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @string.special.url
let T : Type = { x : Natural, y : Optional Text }
    ^ @type
      ^ @punctuation.delimiter
        ^^^^ @type.builtin
                 ^ @variable.other.member
                     ^^^^^^^ @type.builtin
                                  ^^^^^^^^ @type.builtin
                                           ^^^^ @type.builtin
let U = < A : Natural | B >
        ^ @punctuation.bracket
          ^ @type.enum.variant
                      ^ @punctuation.delimiter
let f = \(n : Natural) -> if Natural/even n then "e${Natural/show n}\n" else ''
        ^ @operator
          ^ @variable.parameter
                       ^^ @operator
                          ^^ @keyword.control.conditional
                             ^^^^^^^^^^^^ @function.builtin
                                          ^ @variable.parameter
                                            ^^^^ @keyword.control.conditional
                                                 ^^ @string
                                                   ^^ @punctuation.special
                                                                   ^ @punctuation.special
                                                                    ^^ @constant.character.escape
                                                                        ^^^^ @keyword.control.conditional
  multi
  ''
in  { x = +1, y = [ 1.5, 2 ] # [ 3 ], z = U.A 1 // a /\ { q = True && False }, w = merge { A = 1 } u } ? env:HOME as Text
^^ @keyword
      ^ @variable.other.member
          ^^ @constant.numeric.integer
                    ^^^ @constant.numeric.float
                             ^ @operator
                                          ^ @type
                                            ^ @type
                                                ^^ @operator
                                                   ^ @variable
                                                     ^^ @operator
                                                              ^^^^ @constant.builtin.boolean
                                                                   ^^ @operator
                                                                                   ^^^^^ @function.builtin
                                                                                                       ^ @operator
                                                                                                         ^^^^ @keyword.control.import
                                                                                                             ^^^^ @variable.builtin
                                                                                                                  ^^ @keyword.operator
                                                                                                                     ^^^^ @type.builtin
