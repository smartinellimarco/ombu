; The objects of a file, as `lib.menu = HMENU` and `page {`
(source_file
  (assignment
    name: (path) @name
    value: (value
      .
      (text) @_object
      .)) @definition.constant
  (#match? @_object "^[A-Z][A-Z_]+$"))

(source_file
  (block_statement
    name: (path) @name) @definition.module)

(conditional
  (block_statement
    name: (path) @name) @definition.module)
