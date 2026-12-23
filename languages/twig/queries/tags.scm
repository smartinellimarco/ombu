((tag_statement
  (tag) @_tag
  .
  (variable) @name) @definition.module
  (#eq? @_tag "block"))

(macro_statement
  (method) @name) @definition.function
