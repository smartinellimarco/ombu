((command
  (keyword) @_keyword
  .
  (unit) @name) @definition.module
  (#eq? @_keyword "module"))

((command
  (keyword) @_keyword
  .
  (unit) @name) @definition.class
  (#any-of? @_keyword "internal" "singleton"))

(command
  (identifier) @name
  .
  [
    (float)
    (number)
  ]) @definition.class
