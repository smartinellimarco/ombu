; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(lambda_expression
  label: (_) @parameter.inside @parameter.around
  expression: (_) @function.inside) @function.around

(assert_expression
  (expression) @test.inside) @test.around

(list_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

[
  (record_literal_entry
    (expression) @entry.inside)
  (record_type_entry
    (expression) @entry.inside)
] @entry.around

[
  (record_type)
  (union_type)
] @class.around

(line_comment
  (line_comment_content) @comment.inside)

(line_comment)+ @comment.around

(block_comment
  (block_comment_content) @comment.inside) @comment.around
