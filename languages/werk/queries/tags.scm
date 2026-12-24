(task_recipe
  name: (identifier) @name) @definition.function

(build_recipe
  name: (pattern) @name) @definition.function

(let_statement
  name: (identifier) @name) @definition.constant

(config_statement
  name: (identifier) @name) @definition.constant
