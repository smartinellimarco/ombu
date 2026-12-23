(assignment
  left: (identifier) @name) @definition.variable

((module
  (property
    field: (identifier) @_field
    value: (interpreted_string_literal) @name)) @definition.module
  (#eq? @_field "name")
  (#offset! @name 0 1 0 -1))
