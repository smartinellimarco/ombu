; From Helix (MPL-2.0).

(defun) @function.around

(defun
  (defun_header)
  .
  (_) @function.inside)

(defun_header
  lambda_list: (list_lit
    (_) @parameter.inside @parameter.around))

((list_lit
  .
  (sym_lit) @_define) @class.around
  (#any-of? @_define "defclass" "defstruct"))

(list_lit
  (_) @entry.inside @entry.around)

(vec_lit
  (_) @entry.inside @entry.around)

[
  (comment)
  (block_comment)
] @comment.inside

(comment)+ @comment.around

(block_comment) @comment.around
