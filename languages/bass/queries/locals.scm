; From nvim-treesitter (Apache-2.0).

((list
  .
  (symbol) @_define) @local.scope
  (#any-of? @_define "defn" "defop" "fn" "op"))

((list
  .
  (symbol) @_define
  .
  (symbol)?
  .
  (cons
    (symbol) @local.definition.variable.parameter))
  (#any-of? @_define "defn" "defop" "fn" "op"))

(symbol) @local.reference

(list
  .
  (symbol) @_)

(keyword
  (symbol) @_)
