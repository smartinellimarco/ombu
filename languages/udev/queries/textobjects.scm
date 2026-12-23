(rule) @function.inside @function.around

(rule
  ([
    (assignment
      (value
        (content) @entry.inside))
    (match
      (value
        (content) @entry.inside))
  ] @entry.around
    .
    ","? @entry.around))

(comment) @comment.inside

(comment)+ @comment.around
