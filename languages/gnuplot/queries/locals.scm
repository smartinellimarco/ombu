(def_func) @local.scope

(def_func
  (function
    parameters: (parameter_list
      (identifier) @local.definition.variable.parameter)))

(identifier) @local.reference

(function
  name: (identifier) @_)
