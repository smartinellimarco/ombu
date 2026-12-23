(prim_definition
  (block) @class.inside) @class.around

(variant
  (block) @class.inside) @class.around

(list
  "["
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(list_proxy
  ((arc_path) @entry.inside
    .
    ","? @entry.around) @entry.around)

(prim_paths
  ((prim_path) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
