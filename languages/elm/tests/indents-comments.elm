type Msg
    -- below
    = Up
        ^ 0 eof
    | Down

type alias A = -- after
    { a : Int
    , b : Int
    }

run : Int -> Int
run a =
    -- below
    let -- after
        b =
            -- below
            1

        c = -- after
            f a
    in
    if a > b then
        -- below
        c

    else -- after
        case a of
            -- below
            1 -> -- after
                2

            _ ->
                -- below
                [ a
                , b
                ] -- after
                    |> f
