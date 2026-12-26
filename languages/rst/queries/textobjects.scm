(section) @class.around

[
  (bullet_list
    (list_item
      (body) @entry.inside) @entry.around)
  (enumerated_list
    (list_item
      (body) @entry.inside) @entry.around)
]

(definition_list
  (list_item
    (definition) @entry.inside) @entry.around)

(field_list
  (field
    (field_body) @entry.inside) @entry.around)

(option_list
  (list_item
    (body) @entry.inside) @entry.around)

(cell) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
