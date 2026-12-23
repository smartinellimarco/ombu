(ldif_change_record
  (changerecord) @class.inside) @class.around

(attributeTypeAndValue
  (string) @entry.inside) @entry.around

(mod_spec) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
