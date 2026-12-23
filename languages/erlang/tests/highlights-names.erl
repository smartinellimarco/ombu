% a
^^^ @comment.line
-module(foo).
^^^^^^^ @keyword.storage.type
        ^^^ @namespace
-behaviour(gen_server).
^^^^^^^^^^ @keyword
           ^^^^^^^^^^ @namespace
-export([start/1, stop/0]).
^^^^^^^ @keyword.control.import
         ^^^^^ @function
               ^ @constant.numeric.integer
-export_type([t/0]).
^^^^^^^^^^^^ @keyword.control.import
              ^ @type
-include("a.hrl").
^^^^^^^^ @keyword.control.import
         ^^^^^^^ @string
-define(MAX, 10).
^^^^^^^ @keyword.directive
        ^^^ @constant
-define(LOG(X), io:format("~p", [X])).
        ^^^ @function.macro
            ^ @variable.parameter
                ^^ @namespace
                  ^ @punctuation.delimiter
                   ^^^^^^ @function
-record(state, {name = undefined :: atom(), count}).
^^^^^^^ @keyword.storage.type
        ^^^^^ @type
                ^^^^ @variable.other.member
                       ^^^^^^^^^ @string.special.symbol
                                 ^^ @operator
                                    ^^^^ @type
-type t(A) :: {ok, A} | #state{}.
^^^^^ @keyword.storage.type
      ^ @type
        ^ @type.parameter
               ^^ @string.special.symbol
                      ^ @operator
                        ^ @type
                         ^^^^^ @type
-spec run(integer()) -> {ok, t()}.
^^^^^ @keyword
      ^^^ @function
          ^^^^^^^ @type
                     ^^ @operator
-doc "a".
^^^^ @attribute
     ^^^ @comment.block.documentation
-ifdef(TEST).
^ @keyword.directive
 ^^^^^ @keyword.directive
       ^^^^ @constant
-endif.
^ @operator
run(X, _) when X > 1 ->
^^^ @function
    ^ @variable.parameter
       ^ @variable.builtin
          ^^^^ @keyword
               ^ @variable.parameter
    #state{name = N} = X,
           ^^^^ @variable.other.member
                  ^ @variable
    ?MAX + ?LOG(a) + 2.5,
    ^ @constant
     ^^^ @constant
           ^ @function.macro
            ^^^ @function.macro
                     ^^^ @constant.numeric.float
    F = fun(Z) -> Z end,
        ^^^ @keyword.function
            ^ @variable.parameter
                  ^ @variable.parameter
    fun run/1, fun lists:map/2,
    ^^^ @keyword.function
        ^^^ @function
                   ^^^^^ @namespace
                         ^^^ @function
    case X of
    ^^^^ @keyword.control.conditional
           ^^ @keyword.control.conditional
        {ok, _} -> $a;
                   ^^ @constant.character
        "s" -> S#state.count
                ^ @type
                 ^^^^^ @type
                      ^ @punctuation.delimiter
                       ^^^^^ @variable.other.member
    end,
    ^^^ @keyword
    if true -> 2 end,
    ^^ @keyword.control.conditional
       ^^^^ @constant.builtin.boolean
    receive <<B:8/binary>> -> ok after 100 -> #{a => 1} end,
    ^^^^^^^ @keyword.control.conditional
                  ^^^^^^ @type.builtin
                                 ^^^^^ @keyword
                                              ^ @punctuation.bracket
                                               ^ @punctuation.bracket
                                                ^ @variable.other.member
                                                  ^^ @operator
    try throw(x) catch error:E -> E after ok end,
    ^^^ @keyword.control.exception
        ^^^^^ @keyword.control.exception
                 ^^^^^ @keyword.control.exception
                       ^^^^^ @type
                                    ^^^^^ @keyword.control.exception
    X div 2 andalso not Y.
      ^^^ @keyword.operator
            ^^^^^^^ @keyword.operator
                    ^^^ @keyword.operator
