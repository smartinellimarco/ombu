; From Helix (MPL-2.0).

(function_def
  (body)? @function.inside) @function.around

(macro_def
  (body)? @function.inside) @function.around

(argument) @parameter.inside @parameter.around

(line_comment) @comment.inside

(line_comment)+ @comment.around

(bracket_comment) @comment.inside @comment.around
