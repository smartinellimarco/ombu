{ open Parser }
^^ @ocamllex
  ^^^^^^^^^^^ @ocaml
              ^ @ocamllex

(* TODO: more of them *)
^^^^^^^^^^^^^^^^^^^^^^^^ @comment
rule token = parse
^^^^^^^^^^^^^^^^^^ @ocamllex
  | "a" { A }
  ^^^^^^^^ @ocamllex
          ^ @ocaml
            ^ @ocamllex

{
^ @ocamllex
let a = 1
^^^^^^^^^ @ocaml
}
^ @ocamllex
