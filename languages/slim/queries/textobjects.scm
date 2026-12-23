(tag
  (block)? @xml-element.inside) @xml-element.around

(attribute
  (_)
  (_) @entry.inside) @entry.around

(parameters
  ([
    (identifier)
    (literal)
  ] @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
