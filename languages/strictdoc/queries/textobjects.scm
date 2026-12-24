(node
  (field)+ @class.inside) @class.around

(composite_node
  (opening)
  .
  (_)+ @class.inside
  .
  (closing)) @class.around

(field
  value: (_) @entry.inside) @entry.around

(item
  "-"
  .
  (_)+ @entry.inside) @entry.around
