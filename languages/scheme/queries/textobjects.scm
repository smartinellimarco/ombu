; From Helix (MPL-2.0).

((list
  .
  (symbol) @_define
  .
  (list)
  .
  (_) @function.inside) @function.around
  (#eq? @_define "define"))

((list
  .
  (symbol) @_lambda
  .
  (_)
  .
  (_) @function.inside) @function.around
  (#any-of? @_lambda "lambda" "λ"))

((list
  .
  (symbol) @_define
  .
  (symbol)) @class.around
  (#eq? @_define "define-record-type"))

((list
  .
  (symbol) @_define
  .
  (list
    .
    (symbol)
    (symbol) @parameter.inside @parameter.around))
  (#eq? @_define "define"))

((list
  .
  (symbol) @_lambda
  .
  (list
    (symbol) @parameter.inside @parameter.around))
  (#any-of? @_lambda "lambda" "λ"))

(list
  (_) @entry.inside @entry.around)

(vector
  (_) @entry.inside @entry.around)

[
  (comment)
  (block_comment)
] @comment.inside

(comment)+ @comment.around

(block_comment) @comment.around
