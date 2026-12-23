(component_definition
  name: (_) @name) @definition.class

[
  (module_definition
    name: (_) @name)
  (provider_definition
    name: (_) @name)
  (store_definition
    name: (_) @name)
] @definition.module

(type_definition
  name: (_) @name) @definition.type

(function_definition
  name: (_) @name) @definition.function

(constant_definition
  name: (_) @name) @definition.constant

[
  (get_definition
    name: (_) @name)
  (property_definition
    name: (_) @name)
  (state_definition
    name: (_) @name)
  (style_definition
    name: (_) @name)
] @definition.field

(suite_definition
  name: (_) @name) @definition.module

(test
  name: (_) @name) @definition.function
