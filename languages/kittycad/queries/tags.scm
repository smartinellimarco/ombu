(variable_declaration
  (fn_definition
    .
    (identifier) @name)) @definition.function

(kcl_program
  (body_item
    (variable_declaration
      (non_fn_definition
        .
        (identifier) @name)) @definition.constant))
