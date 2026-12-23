(function_definition
  name: (function_name) @name) @definition.function

(const_var_declarations
  name: (identifier) @name) @definition.constant

(global_var_declarations
  name: (identifier) @name) @definition.variable
