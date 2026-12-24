; inherits: c

[
  (subroutine_definition
    name: (identifier) @function)
  (task_definition
    name: (identifier) @function)
]

(start_statement
  task: (identifier) @function)

(stop_statement
  task: (identifier) @function)

(reference_declarator
  (identifier) @variable.parameter)

((type_identifier) @type.builtin
  (#eq? @type.builtin "mutex"))

[
  "sub"
  "task"
] @keyword.function

[
  "repeat"
  "until"
] @keyword.control.repeat

[
  "acquire"
  "monitor"
  "start"
  "stop"
] @keyword.control

"catch" @keyword.control.exception
