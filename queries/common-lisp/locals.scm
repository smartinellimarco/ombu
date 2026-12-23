[
  (defun)
  (loop_macro)
] @local.scope

(defun_header
  lambda_list: (list_lit
    (sym_lit) @local.definition.variable.parameter))

(defun_header
  lambda_list: (list_lit
    (list_lit
      .
      (sym_lit) @local.definition.variable.parameter)))

(sym_lit) @local.reference

(list_lit
  .
  (sym_lit) @_)
