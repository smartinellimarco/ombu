(function_definition
  name: (_) @name) @definition.function

(class_body
  (function_definition
    name: (_) @name) @definition.method)

(class_definition
  name: (_) @name) @definition.class

(interface_definition
  name: (_) @name) @definition.interface
