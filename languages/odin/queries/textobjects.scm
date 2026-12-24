; From Helix (MPL-2.0).

(procedure_declaration
  (procedure
    (block) @function.inside)) @function.around

(procedure_declaration
  (asm_procedure
    (asm_code) @function.inside)) @function.around

(overloaded_procedure_declaration) @function.around

[
  (bit_field_declaration)
  (enum_declaration)
  (struct_declaration)
  (union_declaration)
] @class.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_expression
  argument: ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(field) @entry.inside @entry.around

(struct_field
  (_)
  (_) @entry.inside) @entry.around

((procedure_declaration
  (attributes
    (attribute
      (identifier) @_name))
  (procedure
    (block) @test.inside)) @test.around
  (#eq? @_name "test"))

(comment) @comment.inside

(comment)+ @comment.around

(block_comment) @comment.inside @comment.around
