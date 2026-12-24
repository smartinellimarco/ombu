let a =
    [ @"b"
      @"c"
      "d" ]

type E with

    /// f
    member x.G = 1

type R =
    internal
            ^ 4 eof
        { A: int
          B: int }

    member x.C = 1

type U =
    | V of
        W *
           ^ 4 eof
        X
    | Y

let a =
    match b with
    | C, D when
        E
        ->
          ^ 12 eof
        f
         ^ 8
    | _ -> 1

let g
    (h: int)
    : int
    =
     ^ 8 eof
    h

let rec i =
    try
        j
         ^ 8
    finally
        k

and l =
    // m
    n
    |> o
        ^ 4 eof
        "p"
        q
         ^ 8
    |> r (fun s ->
        // t
        u
    )

module M =
    type B =
        { C: string
          D: string }

    type E =
        {
            /// a
            F: string
            G: string
        }

        member x.H = 1

    let i =
        try
            j
            |> K.l "a"
            |> K.m
                  ^ 12
        with e ->
            n

    let o =
        P()
        |> Q.r
        |> Q.s

    let t
        (u: V)
        (w: X)
        =
         ^ 12 eof
        y

    let z =
        a
        |> L.m (function
            | B c when d -> e
            | _ -> f)

module S =

    let a b =
        b

    let c = 1
    let d = 1

module T =
    // a
    // b
    let c =
        // b
        // c
        a
        b

    let e x =
        if x then
            // a
            b
            c
             ^ 12
        elif y then
            // c
            d
             ^ 12
        else
            // a
            e
            f

    type F() =
        // a
        let g = 1
        /// b
        member _.A =
            // c
            g

        interface I with
            // a
            member _.B =
                1

            member _.C = 2

    type U =
        // a
        | A
        // b
        | B

    let h =
        match a with
        // a
        | A ->
            // a
            b
            c
             ^ 12
        | B ->
            fun a ->
                // b
                c
                d
