f(G, 1) ->
    X = case G of
        a ->
            b;
        c ->
            d
    end,
    Y =
        h(X),
    try
        k(Y)
    catch
        _:_ ->
            l
    after
        m
    end,
    F = fun(A) ->
        A
    end,
    {
        F,
        1
    }.
