; From Helix (MPL-2.0).

(fn_define) @local.scope

(function_header
  (argument_list
    (argument
      (value
        (var
          (local_var) @local.definition.variable.parameter)))))

(local_var) @local.reference

[
  (global_type
    (local_var) @_)
  (type
    (local_var) @_)
]
