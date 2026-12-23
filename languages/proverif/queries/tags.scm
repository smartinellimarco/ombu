[
  (decl_event
    name: (ident) @name)
  (decl_pred
    name: (ident) @name)
  (decl_process_macro
    name: (ident) @name)
  (function_def
    name: (ident) @name)
  (function_macro_def
    name: (ident) @name)
] @definition.function

[
  (decl_table
    name: (ident) @name)
  (type_def
    name: (ident) @name)
] @definition.type

[
  (decl_const
    .
    (ident) @name)
  (decl_free
    .
    (ident) @name)
] @definition.constant
