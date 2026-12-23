((let_statement
  name: (_) @name
  value: _ @_value) @definition.variable
  (#not-kind-eq? @_value "function"))

(let_statement
  name: (_) @name
  value: (function)) @definition.function

(pattern_statement
  name: (_) @name) @definition.function

((command
  (word) @_table
  .
  (word) @name) @definition.struct
  (#eq? @_table "table")
  (#match? @definition.struct "^\\.create"))

((command
  (word) @name
  .
  (command_group)
  .
  (block)) @definition.function
  (#match? @definition.function "^\\.(create|alter)"))
