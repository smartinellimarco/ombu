((source_file
  (field
    (label
      (identifier) @name)) @definition.type)
  (#match? @name "^_?#"))

((source_file
  (field
    (label
      (identifier) @name)) @definition.field)
  (#not-match? @name "^_?#"))
