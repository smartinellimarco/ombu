module A

type B =
    | C
    | D of int

type E(x: int) =
    let y = x

    member this.F a =
        a + y

let rec g a =
    match a with
    | Some n ->
        n
         ^ 8
    | None ->
        0

let h =
    async {
        let! z = g 1

        if z > 1 then
            return z
                    ^ 12
        else
            return 2
    }

let i =
    [ 1; 2 ]
    |> List.map (fun q ->
        q + 1
    )
