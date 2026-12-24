((document
  .
  (node
    type: (node_type) @_type
    (field
      name: (field_name) @_name
      value: (value) @name) @definition.module))
  (#eq? @_type "DOCUMENT")
  (#eq? @_name "TITLE"))

((composite_node
  (field
    name: (field_name) @_name
    value: (value) @name)) @definition.section
  (#eq? @_name "TITLE"))

((node
  (field
    name: (field_name) @_name
    value: (value) @name)) @definition.struct
  (#eq? @_name "UID"))

; - TITLE: STATEMENT
((item
  .
  (field
    name: (field_name) @_name
    value: (value) @name)) @definition.field
  (#eq? @_name "TITLE"))

((item
  .
  (field
    name: (field_name) @_name
    value: (value) @name)) @definition.class
  (#eq? @_name "TAG"))
