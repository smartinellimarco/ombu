(rule
  name: (identifier) @name
  !parameters) @definition.function

(rule
  name: (identifier) @name
  parameters: (_)) @definition.macro
