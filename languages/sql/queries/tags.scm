(create_table
  name: [
    (identifier) @name
    (quoted_identifier) @name
    (qualified_name
      "."
      .
      (_) @name)
  ]) @definition.struct

(create_view
  name: [
    (identifier) @name
    (quoted_identifier) @name
    (qualified_name
      "."
      .
      (_) @name)
  ]) @definition.struct

((create_routine
  [
    "event"
    "function"
    "proc"
    "procedure"
    "trigger"
  ]
  name: [
    (identifier) @name
    (quoted_identifier) @name
    (qualified_name
      "."
      .
      (_) @name)
  ]) @definition.function)

((create_routine
  "package"
  name: [
    (identifier) @name
    (quoted_identifier) @name
    (qualified_name
      "."
      .
      (_) @name)
  ]) @definition.module)

(routine
  name: [
    (identifier) @name
    (quoted_identifier) @name
    (qualified_name
      "."
      .
      (_) @name)
  ]) @definition.function

((create_statement
  (keyword) @_kind
  name: [
    (identifier) @name
    (quoted_identifier) @name
    (qualified_name
      "."
      .
      (_) @name)
  ]) @definition.type
  (#match? @_kind "^(?i:domain|type)$"))

((create_statement
  (keyword) @_kind
  name: [
    (identifier) @name
    (quoted_identifier) @name
    (qualified_name
      "."
      .
      (_) @name)
  ]) @definition.module
  (#match? @_kind "^(?i:database|schema)$"))
