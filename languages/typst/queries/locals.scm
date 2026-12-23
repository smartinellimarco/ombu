[
  (for)
  (lambda)
  (let)
] @local.scope

(lambda
  pattern: (ident) @local.definition.variable.parameter)

(lambda
  pattern: (group
    (ident) @local.definition.variable.parameter))

(lambda
  pattern: (group
    (tagged
      field: (ident) @local.definition.variable.parameter)))

(let
  pattern: (call
    (group
      (ident) @local.definition.variable.parameter)))

(let
  pattern: (call
    (group
      (tagged
        field: (ident) @local.definition.variable.parameter))))

(let
  pattern: (call
    (group
      (elude
        (ident) @local.definition.variable.parameter))))

(for
  pattern: (ident) @local.definition.variable)

(for
  pattern: (group
    (ident) @local.definition.variable))

(ident) @local.reference

(field
  field: (ident) @_)

(tagged
  field: (ident) @_)

(raw_blck
  lang: (ident) @_)
