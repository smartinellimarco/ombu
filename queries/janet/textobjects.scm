((par_tup_lit
  .
  (sym_lit) @_define
  (sqr_tup_lit)
  .
  (_) @function.inside) @function.around
  (#any-of? @_define "defn" "defn-" "defmacro" "defmacro-" "varfn" "fn"))

((par_tup_lit
  .
  (sym_lit) @_define
  (sqr_tup_lit
    (_) @parameter.inside @parameter.around))
  (#any-of? @_define "defn" "defn-" "defmacro" "defmacro-" "varfn" "fn"))

(par_tup_lit
  (_) @entry.inside @entry.around)

(sqr_tup_lit
  (_) @entry.inside @entry.around)

(par_arr_lit
  (_) @entry.inside @entry.around)

(sqr_arr_lit
  (_) @entry.inside @entry.around)

(struct_lit
  (_) @entry.inside @entry.around)

(tbl_lit
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
