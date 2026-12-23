(method_definition) @function.around

(class_definition) @class.around

(field_definition) @entry.inside @entry.around

(annotation_property
  (annotation_value) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
