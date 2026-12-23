-module(test).
 ^^^^^^ @keyword.storage.type
        ^^^^ @namespace
-export([add/2]).
 ^^^^^^ @keyword.control.import
         ^^^ @function
             ^ @constant.numeric.integer

-define(LIMIT, 10).
 ^^^^^^ @keyword.directive
        ^^^^^ @constant
               ^^ @constant.numeric.integer

add(X, Y) when X > 1.5, is_integer(Y) ->
^ @function
    ^ @variable.parameter
          ^^^^ @keyword
                   ^^^ @constant.numeric.float
                        ^^^^^^^^^^ @function
    case X of
    ^^^^ @keyword.control.conditional
           ^^ @keyword.control.conditional
        ok -> io:format("~p\n", [Y]);
        ^^ @string.special.symbol
           ^^ @operator
                 ^^^^^^ @function
                        ^^^^^^ @string
        true -> ?LIMIT
        ^^^^ @constant.builtin.boolean
                 ^^^^^ @constant
    end.
    ^^^ @keyword
