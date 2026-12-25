%{
(* ^ 0 eof
let f x =
(*       ^ 2 eof
  match x with
(*            ^ 2 eof
  | A ->
(*      ^ 4 eof
    b

%}

%token C

%%

d:
  | C {
(*     ^ 6 eof
      e (fun g ->
(*               ^ 8 eof
        g)
    }

h:
(* ^ 2 eof
    i
(*   ^ 4 eof
      { i }
  | j
(*   ^ 2 eof
    k
(*   ^ 4 eof
      { j }
