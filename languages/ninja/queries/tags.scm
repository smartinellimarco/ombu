(rule
  name: (identifier) @name) @definition.function

(pool
  name: (identifier) @name) @definition.class

(manifest
  (let
    name: (identifier) @name) @definition.variable)
