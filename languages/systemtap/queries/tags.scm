(function_definition
  name: (identifier) @name) @definition.function

(preprocessor_macro_definition
  name: (identifier) @name) @definition.macro

(probe_point_definition
  "probe"
  .
  probe_point: (_) @name) @definition.function

(probe_point_alias_prologue
  alias: (_) @name) @definition.function

(probe_point_alias_epilogue
  alias: (_) @name) @definition.function

(variable_declaration
  (identifier) @name) @definition.variable

(init_declarator
  name: (identifier) @name) @definition.variable

(array_declarator
  name: (identifier) @name) @definition.variable
