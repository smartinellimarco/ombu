(function
  .
  (function_clause
    name: (_) @name)) @definition.function

(source_file
  (value_declaration
    pattern: (identifier) @name) @definition.constant)

(type_declaration
  name: (_) @name) @definition.type

(datatype
  name: (_) @name) @definition.type

(object_declaration
  name: (_) @name) @definition.class
