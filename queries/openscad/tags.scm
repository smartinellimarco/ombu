(function_item
  name: (_) @name) @definition.function

(module_item
  name: (_) @name) @definition.function

(source_file
  (var_declaration
    (assignment
      name: (_) @name)) @definition.variable)
