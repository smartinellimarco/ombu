(function_definition
  name: (_) @name) @definition.function

(method_definition
  name: (_) @name) @definition.method

(class_definition
  .
  (class_identifier) @name) @definition.class
