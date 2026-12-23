((par_tup_lit
  .
  (sym_lit) @_define) @local.scope
  (#any-of? @_define "defn" "defn-" "defmacro" "defmacro-" "varfn" "fn"))

((par_tup_lit
  .
  (sym_lit) @_define
  (sqr_tup_lit
    (sym_lit) @local.definition.variable.parameter))
  (#any-of? @_define "defn" "defn-" "defmacro" "defmacro-" "varfn" "fn"))

(sym_lit) @local.reference

(par_tup_lit
  .
  (sym_lit) @_)
