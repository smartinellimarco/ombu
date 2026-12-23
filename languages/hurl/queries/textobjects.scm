; From Helix (MPL-2.0).

(entry) @function.inside @function.around

(json_array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(json_object
  ((json_key_value
    (json_value) @entry.inside) @entry.around
    .
    ","? @entry.around))

(header
  (key_value
    (value_string) @entry.inside)) @entry.around

(assert) @entry.inside @entry.around

(capture) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
