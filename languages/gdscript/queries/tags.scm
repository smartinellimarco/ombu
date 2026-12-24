; From Helix (MPL-2.0).

(class_name_statement
  name: (name) @name) @definition.class

(class_definition
  name: (name) @name) @definition.class

(function_definition
  name: (name) @name) @definition.function

(class_definition
  (class_body
    (function_definition
      name: (name) @name) @definition.method))

(signal_statement
  name: (name) @name) @definition.function

(enum_definition
  name: (name) @name) @definition.enum

(const_statement
  name: (name) @name) @definition.constant

(source
  (variable_statement
    name: (name) @name) @definition.variable)
