((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.function
  (#any-of? @_define "defn" "defmacro" "defn/a"))

((list
  .
  (symbol) @_define
  .
  (symbol) @name) @definition.class
  (#eq? @_define "defclass"))
