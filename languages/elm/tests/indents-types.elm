module Script exposing
    ( A
--     ^ 8 eof
    , b
    )


type Msg
    = OnPageChange
--                ^ 0 eof
        { path : UrlPath
        , query : Maybe String
        }
    | Other
--         ^ 0 eof
        Int


init :
    Pages.Flags.Flags
    ->
        Maybe
--           ^ 0 eof
            { path :
                { path : UrlPath
                }
            , metadata : route
            }
    -> ( Model, Effect Msg )
init a =
    { model
--         ^ 4 eof
        | inFlight =
            b
        , c =
            (if a then
                "b"

             else
--               ^ 17 eof
                "c"
            )
    }


perform :
    { fetch :
        { data : Maybe FormData
        , toMsg : Result Http.Error Url -> pageMsg
        }
        -> Cmd msg
    , submit :
        { values : b
        }
    }
    -> Cmd msg
perform =
    a


last =
    let
        b :
            String
            -> A
        b =
            c
    in
    case
        d
    of
        E ->
            f
