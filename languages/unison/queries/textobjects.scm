; From Helix (MPL-2.0).

(term_declaration
  (term_definition
    body: (block) @function.inside)) @function.around

[
  (ability_declaration)
  (type_declaration)
] @class.around

(type_declaration
  (record) @class.inside)

(type_declaration
  (gadt) @class.inside)

(ability_declaration
  (constructor)+ @class.inside)

(term_definition
  param: (regular_identifier) @parameter.inside @parameter.around)

(literal_list
  (_) @entry.around)

(record
  (record_field
    (field_name)
    (term_type) @entry.inside) @entry.around)

(test_watch_expression
  (watch_kind)
  (_) @test.inside) @test.around

(comment) @comment.inside

(comment)+ @comment.around

(doc_block) @comment.inside @comment.around
