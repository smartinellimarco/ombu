module Main exposing (main, Foo(..))
^^^^^^ @keyword.storage.type
       ^^^^ @namespace
            ^^^^^^^^ @keyword.control.import
                      ^^^^ @function
                            ^^^ @type
                                ^^ @operator
import Html.A as H exposing (..)
^^^^^^ @keyword.control.import
       ^^^^ @namespace
              ^^ @keyword
                 ^ @namespace
{-| doc -}
^^^^^^^^^^ @comment.block.documentation
type alias M = { a : Int, b : List a }
^^^^ @keyword.storage.type
     ^^^^^ @keyword.storage.type
           ^ @type
             ^ @operator
                 ^ @variable.other.member
                   ^ @operator
                     ^^^ @type.builtin
                                   ^ @type.parameter
type Foo a = Bar Int | Baz
     ^^^ @type
         ^ @type.parameter
             ^^^ @type.enum.variant
                     ^ @operator
port x : String -> Cmd msg
^^^^ @keyword.storage.type
     ^ @function
                ^^ @operator
                   ^^^ @type.builtin
                       ^^^ @type.parameter
run : Int -> String
^^^ @function
run a { b, c } =
^^^ @function
    ^ @variable.parameter
        ^ @variable.parameter
    let
    ^^^ @keyword
        d = a.e
        ^ @variable
              ^ @variable.other.member
    in
    ^^ @keyword
    if a > 1 then H.div [] [ text "a" ] else
    ^^ @keyword.control.conditional
       ^ @variable.parameter
         ^ @operator
           ^ @constant.numeric
             ^^^^ @keyword.control.conditional
                  ^ @namespace
                   ^ @punctuation.delimiter
                    ^^^ @function
                             ^^^^ @function
                                        ^^^^ @keyword.control.conditional
    case a of
    ^^^^ @keyword.control.conditional
           ^^ @keyword.control.conditional
        Just z -> .foo z
        ^^^^ @type.enum.variant
             ^ @variable
                  ^ @punctuation.delimiter
                   ^^^ @variable.other.member
        _ -> { a | b = 1.5, c = \q -> q }
        ^ @variable.builtin
                   ^ @variable.other.member
                                ^ @operator
                                 ^ @variable.parameter
                                      ^ @variable.parameter
main = True |> H.y 'c' ("b\n", ())
       ^^^^ @constant.builtin.boolean
            ^^ @operator
                 ^ @function
                   ^ @constant.character
                          ^^ @constant.character.escape
                               ^^ @punctuation.bracket
-- note
^^^^^^^ @comment.line
