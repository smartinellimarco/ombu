type Msg
    = Up
        ^ 0 eof
    | Down

type alias A =
    { a : Int
    , b : Int
    }

run : Int -> Int
run a =
    let
        b =
            1

        c =
            f a
    in
    if a > b then
        c

    else
        case a of
            1 ->
                2

            _ ->
                [ a
                , b
                ]
                    |> f
