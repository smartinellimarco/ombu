; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (chunk)
  (do_statement)
  (for_statement)
  (function_declaration)
  (function_definition)
  (if_statement)
  (repeat_statement)
  (while_statement)
] @local.scope

(parameters
  (identifier) @local.definition.variable.parameter)

((parameters
  (identifier) @local.definition.variable.builtin)
  (#eq? @local.definition.variable.builtin "self"))

(for_numeric_clause
  name: (identifier) @local.definition.variable)

(for_generic_clause
  (variable_list
    (identifier) @local.definition.variable))

(variable_declaration
  (assignment_statement
    (variable_list
      (identifier) @local.definition.variable)))

(variable_declaration
  (variable_list
    (identifier) @local.definition.variable))

; A local function can call itself, and is one wherever it is passed.
((function_declaration
  "local"
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

(variable_declaration
  (assignment_statement
    (variable_list
      .
      name: (identifier) @local.definition.function)
    (expression_list
      .
      value: (function_definition))))

(identifier) @local.reference

; A constant stays one where it is used.
((identifier) @_constant
  (#match? @_constant "^_*[A-Z][A-Z0-9_]+$"))

; Not references: the name of a field, a method, a label or an attribute, and what is called, which
; is a function whatever it was bound to.
(dot_index_expression
  field: (identifier) @_)

(method_index_expression
  method: (identifier) @_)

(field
  name: (identifier) @_)

(label_statement
  (identifier) @_)

(goto_statement
  (identifier) @_)

(attribute
  (identifier) @_)

(function_call
  name: (identifier) @_)
