%{ open Ast %}
^^^ @menhir
   ^^^^^^^^^ @ocaml
            ^^ @menhir

(* TODO: more *)
^^^^^^^^^^^^^^^^ @comment
%%
^^ @menhir

main: EOF { () }
^^^^^^^^^^^^ @menhir
            ^^^ @ocaml
               ^ @menhir

%%
^^ @menhir

let zero = 0
^^^^^^^^^^^^ @ocaml
