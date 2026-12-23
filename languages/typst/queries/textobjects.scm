; From Helix (MPL-2.0).

(let
  pattern: (call)
  value: (_) @function.inside) @function.around

(lambda
  value: (_) @function.inside) @function.around

(section
  (content)? @class.inside) @class.around

(call
  (group
    ((_) @parameter.inside
      .
      ","? @parameter.around) @parameter.around))

(lambda
  pattern: (group
    ((_) @parameter.inside
      .
      ","? @parameter.around) @parameter.around))

(group
  (tagged
    field: (_)
    (_) @entry.inside) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
