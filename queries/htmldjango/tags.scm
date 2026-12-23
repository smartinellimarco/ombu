((paired_statement
  .
  "{%"
  .
  (tag_name) @_tag
  .
  (variable
    (variable_name) @name)) @definition.module
  (#eq? @_tag "block"))
