(mixin_definition
  (children) @function.inside) @function.around

(tag
  [
    (children)
    (text_block)
  ]? @xml-element.inside) @xml-element.around

(attributes
  ((attribute) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(attribute
  (attribute_name)
  [
    "!="
    "="
  ]
  (_) @entry.inside) @entry.around

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((javascript) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
