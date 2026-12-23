(entity
  name: (identifier) @name) @definition.class

(constructor
  name: (identifier) @name) @definition.constructor

[
  (behavior
    name: (identifier) @name)
  (method
    name: (identifier) @name)
] @definition.method

(field
  name: (identifier) @name) @definition.field
