; From Helix (MPL-2.0).

(pair
  (_)
  (_) @entry.inside) @entry.around

(array
  (_) @entry.inside @entry.around)

(comment)+ @comment.around

(comment) @comment.inside

[
  (table)
  (table_array_element)
] @class.around
