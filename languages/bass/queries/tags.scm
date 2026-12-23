((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.function
  (#any-of? @_define "defn" "defop"))

((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.constant
  (#eq? @_define "def"))
