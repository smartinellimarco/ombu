(function_definition
  name: (identifier) @name) @definition.function

(function_definition
  name: (property_name) @name) @definition.function

(function_signature
  name: (identifier) @name) @definition.function

(class_definition
  name: (identifier) @name) @definition.class

(properties
  (property
    name: (identifier) @name) @definition.field)
