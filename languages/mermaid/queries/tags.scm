[
  (class_declaration
    name: (_) @name)
  (entity_declaration
    name: (_) @name)
] @definition.class

(method
  name: (_) @name) @definition.method

(rule
  name: (_) @name) @definition.function

(embedded_diagram
  name: (_) @name) @definition.module

(namespace
  name: (_) @name) @definition.module

(subgraph
  name: (_) @name) @definition.module

(section
  name: (_) @name) @definition.section

(git_command
  "branch"
  (name) @name) @definition.module

; block:name … end
(block
  "block"
  ":"
  .
  (chain
    .
    (node
      name: (_) @name))) @definition.module

(actor
  (node
    name: (_) @name) @definition.type)

; Person(name, "text")
((element
  kind: (name) @_kind
  (arguments
    .
    (argument) @name)) @definition.type
  (#not-match? @_kind "^(Bi)?Rel|^Update"))

(set
  .
  "set"
  .
  (_) @name) @definition.type

[
  (block_arrow
    name: (_) @name)
  (component
    name: (_) @name)
  (connector
    name: (_) @name)
  (data_statement
    name: (_) @name)
  (element
    name: (_) @name)
  (entity_statement
    name: (_) @name)
  (json_declaration
    name: (_) @name)
  (participant
    name: (_) @name)
  (pipeline
    name: (_) @name)
  (requirement
    name: (_) @name)
  (service
    name: (_) @name)
  (state_declaration
    name: (_) @name)
] @definition.type
