; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (function_expression)
  (let_expression)
  (rec_attrset_expression)
] @local.scope

(formal
  name: (identifier) @local.definition.variable.parameter)

(function_expression
  universal: (identifier) @local.definition.variable.parameter)

(let_expression
  (binding_set
    (binding
      attrpath: (attrpath
        .
        (identifier) @local.definition.variable
        .))))

(let_expression
  (binding_set
    (binding
      attrpath: (attrpath
        .
        (identifier) @local.definition.function
        .)
      expression: (function_expression))))

(variable_expression
  name: (identifier) @local.reference)
