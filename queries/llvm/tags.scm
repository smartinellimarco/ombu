[
  (declare
    (function_header
      name: _ @name))
  (fn_define
    (function_header
      name: _ @name))
] @definition.function

(global_global
  .
  (global_var) @name) @definition.variable

(global_type
  .
  (local_var) @name) @definition.type
