; From nvim-treesitter (Apache-2.0).

[
  (block)
  (body)
  (dag_initializer)
  (list_initializer)
  (multiclass_body)
  (template_args)
] @indent

[
  ")"
  ">"
  "]"
  "}"
] @outdent

[
  (code)
  (multiline_comment)
] @opaque

(let
  "{" @anchor) @indent

(defset
  "{" @anchor) @indent

(operator
  "(" @anchor) @indent

(record_body
  (parent_class_list) @indent)

; What is left open
(ERROR
  "<" @opener) @indent @extend
