((file
  (value_declaration
    (decl_left
      (identifier_pattern
        (identifier) @name))
    body: (expr_body
      (anon_fun_expr))) @definition.function))

((file
  (value_declaration
    (decl_left
      (identifier_pattern
        (identifier) @name))
    body: (expr_body
      (_) @_value)) @definition.constant)
  (#not-kind-eq? @_value "anon_fun_expr"))

(nominal_methods
  (value_declaration
    (decl_left
      (identifier_pattern
        (identifier) @name))) @definition.method)

(alias_type_def
  .
  (apply_type
    .
    (concrete_type) @name)) @definition.type

(nominal_type_def
  .
  (apply_type
    .
    (concrete_type) @name)) @definition.type

(opaque_type_def
  .
  (apply_type
    .
    (concrete_type) @name)) @definition.type
