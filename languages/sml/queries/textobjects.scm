(fun_dec) @function.around

(fmrule
  body: (_) @function.inside)

(fmrule
  args: (_) @parameter.inside @parameter.around)

(fn_exp) @function.around

(theorem_dec) @function.around

(theorem_dec
  (proof
    body: (_) @function.inside))

(theorem_dec
  body: (_) @function.inside)

(definition_dec
  (quoted_text) @function.inside) @function.around

(structure_strdec) @class.around

(struct_strexp) @class.inside

(datatype_dec) @class.around

(list_exp
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_exp
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record_exp
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(mrule) @entry.inside @entry.around

(conbind) @entry.inside @entry.around

[
  (block_comment)
  (line_comment)
] @comment.inside @comment.around
