(mixin_definition
  (children) @function.inside) @function.around

(tag
  (children)? @xml-element.inside) @xml-element.around

(attributes
  ((attribute) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(attribute
  (attribute_name)
  (_) @entry.inside) @entry.around

(mixin_attributes
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
