(nonterminal
  (alternatives) @class.inside) @class.around

(action
  (code) @function.inside) @function.around

(parameters
  (parameter) @parameter.inside @parameter.around)

(macro_parameters
  (identifier) @parameter.inside @parameter.around)

[
  (alternative)
  (conversion)
  (match_item)
] @entry.inside @entry.around

[
  (block_comment)
  (line_comment)+
] @comment.inside @comment.around
