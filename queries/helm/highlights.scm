; inherits: gotmpl
; From Helix (MPL-2.0).

; What Helm adds to the functions of Go
((function_call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "include"
    "lookup" "required" "tpl" "toYaml" "fromYaml" "fromYamlArray" "toJson" "fromJson" "fromJsonArray"
    "toToml" "fromToml"))
