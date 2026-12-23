(function_or_value_defn
  "=" @anchor
  .
  (_) @indent)

(method_or_prop_defn
  "=" @anchor
  .
  (_) @indent)

(rule
  "->" @anchor
  .
  (_) @indent)

(fun_expression
  "->" @anchor
  .
  (_) @indent)

(if_expression
  "then" @anchor
  .
  (_) @indent)

(if_expression
  "else" @anchor
  .
  (_) @indent)

(elif_expression
  "then" @anchor
  .
  (_) @indent)

(while_expression
  "do" @anchor
  .
  (_) @indent)

(for_expression
  "do" @anchor
  .
  (_) @indent)

(module_defn
  "=" @anchor
  .
  (_) @indent)

(union_type_defn
  "=" @anchor
  (union_type_cases) @indent)

(enum_type_defn
  "=" @anchor
  (enum_type_cases) @indent)

(anon_type_defn
  "=" @anchor
  (type_extension_elements) @indent)

(interface_implementation
  "with" @anchor
  (member_defn) @indent)

(try_expression
  "try" @anchor
  .
  (_) @indent)

; `a |> f (b)` is read as `(a |> f) (b)`
((application_expression
  .
  (_) @_function) @indent
  (#not-kind-eq? @_function "infix_expression"))

[
  (array_expression)
  (brace_expression)
  (ce_expression)
  (list_expression)
  (paren_expression)
  (paren_pattern)
  (record_type_defn)
] @indent

[
  ")"
  "]"
  "|]"
  "}"
] @outdent

[
  (block_comment)
  (triple_quoted_string)
] @opaque
