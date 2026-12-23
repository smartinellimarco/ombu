[
  (serviceSpec
    "{"
    _* @class.inside
    "}")
  (structType
    "{"
    _* @class.inside
    "}")
] @class.around

[
  (typeAlias)
  (typeGroupAlias)
] @class.around

(serviceBody
  (serviceRoute) @function.inside) @function.around

(serviceRoute
  (body) @parameter.inside @parameter.around)

[
  (anonymousField) @entry.inside
  (normalField
    (fieldType) @entry.inside)
] @entry.around

(pair
  (key) @entry.around
  .
  ":"
  .
  (VALUE) @entry.inside @entry.around)

(handlerPair
  (key) @entry.around
  .
  ":"
  .
  (_) @entry.inside @entry.around)

(identPair
  (key) @entry.around
  .
  ":"
  .
  (_) @entry.inside @entry.around)

(importGroup
  (importValue) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
