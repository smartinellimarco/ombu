(operation
  name: (operation_name) @_name
  (region
    "{"
    _+ @function.inside
    "}")
  (#match? @_name "(func|sequence)$")) @function.around

(operation
  name: (operation_name) @_name
  (region
    "{"
    _+ @class.inside
    "}")
  (#match? @_name "module$")) @class.around

; `%a: i32 {attributes}`
(operation
  name: (operation_name) @_name
  (group
    (value) @parameter.inside @parameter.around
    .
    ":" @parameter.inside @parameter.around
    .
    (_) @parameter.inside @parameter.around
    .
    (dictionary)? @parameter.inside @parameter.around
    .
    ","? @parameter.around)
  (#match? @_name "(func|sequence)$"))

(block
  arguments: (group
    (value) @parameter.inside @parameter.around
    .
    ":" @parameter.inside @parameter.around
    .
    (_) @parameter.inside @parameter.around
    .
    ","? @parameter.around))

(attribute_entry) @entry.inside @entry.around

(comment)+ @comment.inside @comment.around
