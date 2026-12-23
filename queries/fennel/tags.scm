(fn_form
  name: (_) @name) @definition.function

(lambda_form
  name: (_) @name) @definition.function

(macro_form
  name: (_) @name) @definition.macro

(program
  (local_form
    (binding_pair
      lhs: (symbol_binding) @name)) @definition.constant)

(program
  (var_form
    (binding_pair
      lhs: (symbol_binding) @name)) @definition.constant)
