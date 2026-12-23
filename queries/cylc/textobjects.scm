; From Helix (MPL-2.0).

(_
  brackets_open: _
  name: _?
  brackets_close: _
  _* @class.inside) @class.around

[
  (graph_setting
    value: _ @entry.inside)
  (setting
    value: _ @entry.inside)
] @entry.around

(task_parameter
  (nametag) @parameter.inside) @parameter.around

(comment) @comment.inside

(comment)+ @comment.around
