(let_binding
  pat: (pattern
    pat: (ident) @name)) @definition.constant

(let_binding
  pat: (pattern
    pat: (ident) @name)
  t1: (term
    (uni_term
      (fun_expr)))) @definition.function

(field_def
  path: (field_path
    (field_path_elem
      (ident) @name)
    .)) @definition.field

(field_def
  path: (field_path
    (field_path_elem
      (ident) @name)
    .)
  t: (term
    (uni_term
      (fun_expr)))) @definition.function
