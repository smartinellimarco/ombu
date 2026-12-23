((list
  .
  (symbol) @_define
  .
  (symbol)
  .
  (list)
  .
  (_) @function.inside) @function.around
  (#any-of? @_define "defn" "defmacro" "defn/a"))

((list
  .
  (symbol) @_define
  .
  (symbol)
  .
  (list
    (symbol) @parameter.inside @parameter.around))
  (#any-of? @_define "defn" "defmacro" "defn/a"))

((list
  .
  (symbol) @_define) @class.around
  (#eq? @_define "defclass"))

(list
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
