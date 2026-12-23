-define(WITH_STACK(Class, Reason, Stack), Class:Reason:Stack ->).
^ @keyword.directive
 ^^^^^^ @keyword.directive
        ^^^^^^^^^^ @function.macro
                   ^^^^^ @variable.parameter
                          ^^^^^^ @variable.parameter
                                  ^^^^^ @variable.parameter
                                          ^^^^^ @variable
                                               ^ @operator
                                                ^^^^^^ @variable
                                                       ^^^^^ @variable
                                                             ^^ @operator

read(Path) ->
^^^^ @function
     ^^^^ @variable.parameter
    try load(Path)
    ^^^ @keyword.control.exception
        ^^^^ @function
    catch
    ^^^^^ @keyword.control.exception
        ?WITH_STACK(_, Reason, Stack)
        ^ @function.macro
                    ^ @variable.builtin
            log(Stack),
            ^^^ @function
            {error, Reason};
             ^^^^^ @string.special.symbol
        throw:done:_ -> ok
        ^^^^^ @type
              ^^^^ @string.special.symbol
                        ^^ @string.special.symbol
    end.
    ^^^ @keyword

pad(Size) -> <<0:Size/unit:8, 1:4/little-signed-integer-unit:2>>.
^^^ @function
    ^^^^ @variable.parameter
             ^ @punctuation.bracket
               ^ @constant.numeric.integer
                     ^ @operator
                      ^^^^ @type.builtin
                           ^ @constant.numeric.integer
                              ^ @constant.numeric.integer
                                ^ @constant.numeric.integer
                                  ^^^^^^ @type.builtin
                                        ^ @operator
                                         ^^^^^^ @type.builtin
                                                ^^^^^^^ @type.builtin
                                                             ^ @constant.numeric.integer
                                                              ^ @punctuation.bracket
