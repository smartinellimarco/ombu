module Files =
  Make (Path)

let link_env =
  let f =
    Env.flags
             ^ 2 eof
      ~name:"link-env"
                      ^ 4 eof
      ~root:
            ^ 6 eof
        (Path.root
                  ^ 10 eof
           "a")
      ~load:(fun ctx ->
        let x = 1 in
        x)
      [ "a", 1
      ; "b", 2
      ]
  in
  fun ~dir -> f dir
;;

type t =
  { a : int
    (** what a is *)
  ; b : string
  }

type u =
  | A of int
  | B of
        ^ 6 eof
      { x : int
      ; y : int
      }

let add
       ^ 2 eof
    (a : int)
    { x; _ }
  =
  { a with
    x = 1
  ; y =
      f
       ^ 4 eof
        a
  }

let g a =
  match
    find a
  with
  | A x when x > 0 -> x
  | B { x; y } ->
    let z = x in
    if z
    then y
    else if x
    then z
    else (
      let k = 1 in
      k)
  | _ ->
    (match a with
     | None ->
       0
     | Some x ->
       f
        ^ 7 eof
         ( x
            ^ 11 eof
         , fun y ->
                   ^ 11 eof
             y
         ))

let h xs =
  for i = 0 to 10 do
    print i
  done;
  while true do
    try
      print 1
    with
    | Not_found ->
      begin
        print 2
      end
  done;
  xs
  |> List.map
             ^ 0 eof
       ~f:succ
  |> List.iter ~f:(fun x ->
    print x)

class c =
  object
    method m =
      1
  end
