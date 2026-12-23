-export([
    f/1
]).

-spec f(X) ->
    {ok, X}
    | error.
f(X) when
    X > 0
->
    receive
        a -> b
    after 100 ->
        c
    end,
    try d() of
        e -> f
    catch throw:G ->
        h(
            G
        )
    end,
    I =
        X +
            1,
    ?J(
        I
    ).
