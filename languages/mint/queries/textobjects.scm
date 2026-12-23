[
  (function_definition
    body: (block
      "{"
      _+ @function.inside
      "}"))
  (get_definition
    body: (block
      "{"
      _+ @function.inside
      "}"))
  (inline_function
    body: (block
      "{"
      _+ @function.inside
      "}"))
] @function.around

(component_definition
  body: (body
    "{"
    _+ @class.inside
    "}")) @class.around

(module_definition
  body: (body
    "{"
    _+ @class.inside
    "}")) @class.around

(provider_definition
  body: (body
    "{"
    _+ @class.inside
    "}")) @class.around

(store_definition
  body: (body
    "{"
    _+ @class.inside
    "}")) @class.around

(type_definition) @class.around

(test
  body: (block
    "{"
    _+ @test.inside
    "}")) @test.around

(argument) @parameter.inside @parameter.around

(arguments
  (_) @parameter.inside @parameter.around)

[
  (attribute
    value: (_) @entry.inside)
  (css_property
    value: (_) @entry.inside)
  (field
    value: (_) @entry.inside)
] @entry.around

(comment) @comment.inside

(comment)+ @comment.around
