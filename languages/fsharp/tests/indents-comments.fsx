module A

type B =
    // below
    | C
    | D of int

type E(x: int) = // after
    let y = x

    member this.F a =
        // below
        a + y

let rec g a = // after
    match a with
    | Some n ->
        // below
        n
         ^ 8
    | None -> // after
        0

let h =
    // below
    async { // after
        let! z = g 1

        if z > 1 then
            // below
            return z
                    ^ 12
        else // after
            return 2
    }

let i =
    // below
    [ 1; 2 ]
    |> List.map (fun q -> // after
        q + 1
    )
