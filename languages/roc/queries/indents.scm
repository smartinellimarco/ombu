; From nvim-treesitter (Apache-2.0).

[
  (apply_type)
  (body_expression)
  (exposing)
  (function_call_pnc_expr)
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
  (packages_list)
  (parenthesized_expr)
  (platform_exposes)
  (platform_header)
  (platform_symbol_map)
  (provides_list)
  (record_expr)
  (record_pattern)
  (record_type)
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
