((function_decl
  name: (identifier) @name) @definition.function
  (#not-has-parent? @definition.function class_member))

(class_member
  (function_decl
    name: (identifier) @name)) @definition.method

(class_decl
  name: (identifier) @name) @definition.class

(variable_definition
  (const_list
    (variable_decl
      variable: (identifier) @name))
  (#not-has-ancestor? @name compound_statement)) @definition.constant
