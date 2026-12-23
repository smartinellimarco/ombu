; Its comments at the end are of the next one
(block
  [
    "Hide"
    "Minimal"
    "Show"
  ] @class.around
  ([
    (action)
    (condition)
    (continue)
  ] @class.inside @class.around
    .
    (comment)*)+)

[
  (action
    (name)
    .
    (_)+ @entry.inside)
  (condition
    (name)
    .
    (_)+ @entry.inside)
] @entry.around

(comment) @comment.inside

(comment)+ @comment.around
