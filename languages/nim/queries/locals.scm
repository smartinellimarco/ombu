; From nvim-treesitter (Apache-2.0).

[
  (block)
  (converter_declaration)
  (do_block)
  (for)
  (func_declaration)
  (func_expression)
  (iterator_declaration)
  (iterator_expression)
  (macro_declaration)
  (method_declaration)
  (proc_declaration)
  (proc_expression)
  (template_declaration)
] @local.scope

(generic_parameter_list
  (parameter_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: (identifier) @local.definition.type.parameter))))

(parameter_declaration_list
  (parameter_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: (identifier) @local.definition.variable.parameter))))

(let_section
  (variable_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: (identifier) @local.definition.variable))))

(var_section
  (variable_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: (identifier) @local.definition.variable))))

(const_section
  (variable_declaration
    (symbol_declaration_list
      (symbol_declaration
        name: (identifier) @local.definition.constant))))

(for
  left: (symbol_declaration_list
    (symbol_declaration
      name: (identifier) @local.definition.variable)))

(tuple_deconstruct_declaration
  (symbol_declaration
    name: (identifier) @local.definition.variable))

(identifier) @local.reference

(dot_expression
  right: (identifier) @_)

(colon_expression
  left: (identifier) @_)

(equal_expression
  left: (identifier) @_)
