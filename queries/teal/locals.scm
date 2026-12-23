; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anon_function)
  (do_statement)
  (function_statement)
  (generic_for_statement)
  (interface_declaration)
  (macroexp_statement)
  (numeric_for_statement)
  (record_declaration)
  (repeat_statement)
  (type_declaration)
  (while_body)
] @local.scope

(arg
  name: (identifier) @local.definition.variable.parameter)

((arg
  name: (identifier) @local.definition.variable.builtin)
  (#eq? @local.definition.variable.builtin "self"))

(typearg
  name: (identifier) @local.definition.type.parameter)

(var_declaration
  declarators: (var_declarators
    (var
      name: (identifier) @local.definition.variable)))

(var_declaration
  declarators: (var_declarators
    .
    (var
      name: (identifier) @local.definition.function)
    .)
  initializers: (expressions
    .
    (anon_function)
    .))

[
  (generic_for_statement
    variable: (identifier) @local.definition.variable)
  (numeric_for_statement
    variable: (identifier) @local.definition.variable)
]

((function_statement
  scope: "local"
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

(identifier) @local.reference

; What is called is a function, and these are names of something else
[
  (function_call
    called_object: (identifier) @_)
  (index
    key: (identifier) @_)
  (table_entry
    key: (identifier) @_)
  (method_index
    key: (identifier) @_)
  (field
    key: (identifier) @_)
  (goto
    (identifier) @_)
]

((identifier) @_constant
  (#match? @_constant "^_*[A-Z][A-Z0-9_]+$"))
