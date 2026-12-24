; From nvim-treesitter (Apache-2.0).

[
  (apply_type)
  (body_expression)
  (exposing)
  (function_call_pnc_expr)
  (implements_list)
  (imported_names)
  (imports)
  (interface_header)
  (list_expr)
  (list_pattern)
  (match_expr)
  (module_exposes)
  (nominal_constructor_expr)
  (nominal_methods)
  (nominal_record_expr)
  (old_app_header)
  (old_package_header)
  (packages_list)
  (parenthesized_expr)
  (platform_exposes)
  (platform_header)
  (platform_symbol_map)
  (provides_list)
  (record_expr)
  (record_pattern)
  (record_type)
  (requires)
  (static_dispatch_list)
  (tag_type)
  (tags_type)
  (tuple_expr)
  (tuple_pattern)
  (tuple_type)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(multiline_string) @opaque

; What hangs from its sign
(value_declaration
  "=" @anchor
  .
  body: (_) @indent)

(var_declaration
  "=" @anchor
  .
  body: (_) @indent)

(expect
  "expect" @anchor
  .
  body: (_) @indent)

(nominal_type_def
  (colon_equals) @anchor
  (implements_clause) @indent)

((annotation_type_def
  ":" @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

(annotation_type_def
  ":" @anchor
  .
  (where_implements) @indent)

; a |> b goes down as it is, and the other operations hang
((bin_op_expr
  (operator) @_operator) @indent
  (#not-any-of? @_operator "->" "|>"))

(match_branch
  [
    (arrow)
    (fat_arrow)
  ] @anchor
  .
  expr: (_) @indent)

(when_expr
  "is" @anchor
  .
  (_)) @indent

(anon_fun_expr
  [
    "|"
    (arrow)
  ] @anchor
  .
  body: (_) @indent)

(if_expr
  guard: (_) @anchor
  .
  (then) @indent)

(else_if
  guard: (_) @anchor
  .
  (then) @indent)

((else
  "else" @anchor
  .
  (_) @indent)
  (#not-kind-eq? @indent "if_expr"))
