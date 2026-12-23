[
  (anonymous_function)
  (block)
  (def)
  (elsif_then)
  (for)
  (if_else)
  (if_then)
  (simple_fun)
  (try)
  (while_do)
] @local.scope

((def
  defined: (var) @local.definition.variable)
  (#set! local.scope "parent"))

((def
  defined: (var) @local.definition.function
  arguments: (_))
  (#set! local.scope "parent"))

[
  (binding
    defined: (var) @local.definition.variable)
  (let
    defined: (var) @local.definition.variable)
]

[
  (binding
    defined: (var) @local.definition.function
    (definition
      (anonymous_function)))
  (let
    defined: (var) @local.definition.function
    (definition
      (anonymous_function)))
]

[
  (list_pattern
    (var) @local.definition.variable)
  (meth_pattern
    (var) @local.definition.variable)
  (spread
    (var) @local.definition.variable)
  (tuple_pattern
    (var) @local.definition.variable)
]

(anonymous_argument
  (var) @local.definition.variable.parameter)

(labeled_argument
  (var) @local.definition.variable.parameter)

((list_pattern
  (var) @local.definition.variable.parameter)
  (#has-ancestor? @local.definition.variable.parameter "arglist"))

((meth_pattern
  (var) @local.definition.variable.parameter)
  (#has-ancestor? @local.definition.variable.parameter "arglist"))

((tuple_pattern
  (var) @local.definition.variable.parameter)
  (#has-ancestor? @local.definition.variable.parameter "arglist"))

; The name of what is taken: `{ artist = singer }`, `~id:name`
(meth_pattern
  (var) @_
  .
  "=")

(labeled_argument
  label: (var) @_
  .
  ":"
  .
  (_))

(for_var
  (var) @local.definition.variable)

(try
  catch: (var) @local.definition.variable)

((var) @local.reference
  (#not-has-parent? @local.reference "let_decoration"))

(app
  name: (var) @_)

(arg_type
  (var) @_)

(content_arg_type
  (var) @_)

(content_type
  (var) @_)

(encoder_params
  (var) @_)

(if_def
  .
  _
  .
  (var) @_)

(meth_type
  (var) @_)

(method_app
  name: (var) @_)

(named_arg
  name: (var) @_)

(source_tracks_type
  (var) @_)

(source_type
  (var) @_)

(type
  (var) @_)
