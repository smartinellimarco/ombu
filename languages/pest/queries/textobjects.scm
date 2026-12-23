; From Helix (MPL-2.0).

(grammar_rule
  (expression) @function.inside) @function.around

(term) @entry.around @entry.inside

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
