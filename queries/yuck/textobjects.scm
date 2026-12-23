((list
  .
  (symbol) @_define) @class.around
  (#any-of? @_define "defwidget" "defwindow"))

((list
  .
  (symbol) @_define
  (array
    (_) @parameter.inside @parameter.around))
  (#any-of? @_define "defwidget" "defwindow"))

(list
  (keyword)
  .
  (_) @entry.inside)

(json_array
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
