(fn_stmt
  [
    function_name: (name) @name
    method_name: (name) @name
  ]) @definition.function

(fn_stmt
  (key
    field_name: (name) @name)
  .
  (paramlist)?) @definition.function

(local_fn_stmt
  function_name: (name) @name) @definition.function

(type_fn_stmt
  function_name: (name) @name) @definition.type

(type_stmt
  left: (name) @name) @definition.type

(local_var_stmt
  (bindinglist
    .
    (binding
      variable_name: (name) @name)
    .)
  (explist
    .
    (anon_fn)
    .)) @definition.function
