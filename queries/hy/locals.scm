((list
  .
  (symbol) @_define) @local.scope
  (#any-of? @_define "defn" "defmacro" "fn"))

((list
  .
  (symbol) @_define
  .
  (symbol)
  .
  (list
    (symbol) @local.definition.variable.parameter))
  (#any-of? @_define "defn" "defmacro" "defn/a"))

((list
  .
  (symbol) @_define
  .
  (list
    (symbol) @local.definition.variable.parameter))
  (#eq? @_define "fn"))

(symbol) @local.reference

(list
  .
  (symbol) @_)
