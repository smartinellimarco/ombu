[
  (letfun_declaration)
  (lemma_declaration)
  (process_declaration)
  (query_declaration)
  (rule)
] @local.scope

(parameters
  (typed_name
    name: (identifier) @local.definition.variable.parameter))

(parameters
  (typed_names
    (identifier) @local.definition.variable.parameter))

(parameters
  (typed_names
    (typed_name
      name: (identifier) @local.definition.variable.parameter)))

(identifier) @local.reference

[
  (_
    type: (identifier) @_)
  (types
    (identifier) @_)
  (application
    name: (identifier) @_)
  (call
    name: (identifier) @_)
]
