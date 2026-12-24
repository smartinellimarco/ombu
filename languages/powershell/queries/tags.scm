(function_definition
  name: (function_name) @name) @definition.function

(class_definition
  name: (type_identifier) @name) @definition.class

(enum_definition
  name: (type_identifier) @name) @definition.enum

(method_definition
  name: (identifier) @name) @definition.method

(property_definition
  name: (_) @name) @definition.field
