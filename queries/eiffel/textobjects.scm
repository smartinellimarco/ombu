; From Helix (MPL-2.0).

(feature_declaration
  (attribute_or_routine
    (feature_body) @function.inside)) @function.around

(class_declaration) @class.around

(feature_clause) @class.inside

(note_entry) @entry.around

(formal_arguments
  (entity_declaration_group) @parameter.inside)

(actuals
  (expression) @parameter.inside)

(comment) @comment.inside

(comment)+ @comment.around
