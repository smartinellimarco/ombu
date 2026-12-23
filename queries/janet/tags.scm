((par_tup_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @name) @definition.function
  (#any-of? @_define "defn" "defn-" "varfn"))

((par_tup_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @name) @definition.macro
  (#any-of? @_define "defmacro" "defmacro-"))

((par_tup_lit
  .
  (sym_lit) @_define
  .
  (sym_lit) @name) @definition.constant
  (#any-of? @_define "def" "def-" "var" "var-"))
