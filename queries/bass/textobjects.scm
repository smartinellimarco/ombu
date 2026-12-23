((list
  .
  (symbol) @_define
  .
  (symbol)
  .
  (cons)
  .
  (_) @function.inside) @function.around
  (#any-of? @_define "defn" "defop"))

((list
  .
  (symbol) @_define
  .
  (cons)
  .
  (_) @function.inside) @function.around
  (#any-of? @_define "fn" "op"))

((list
  .
  (symbol) @_define
  .
  (symbol)?
  .
  (cons
    (_) @parameter.inside @parameter.around))
  (#any-of? @_define "defn" "defop" "fn" "op"))

(cons
  (_) @entry.inside @entry.around)

(scope
  (keyword) @entry.around
  .
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
