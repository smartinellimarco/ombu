[
  (component_declaration
    body: (component_body
      "{"
      .
      (_)* @function.inside
      "}"))
  (fragment_declaration
    body: (component_body
      "{"
      .
      (_)* @function.inside
      "}"))
  (function_declaration
    body: (statement_block
      "{"
      .
      (_)* @function.inside
      "}"))
  (function_expression
    body: (statement_block
      "{"
      .
      (_)* @function.inside
      "}"))
  (method_definition
    body: (statement_block
      "{"
      .
      (_)* @function.inside
      "}"))
  (arrow_function
    body: (_) @function.inside)
] @function.around

(class_declaration
  body: (class_body
    "{"
    .
    (_)* @class.inside
    "}")) @class.around

(jsx_self_closing_element) @xml-element.inside @xml-element.around

(jsx_element
  open_tag: (_)
  (_)* @xml-element.inside
  close_tag: (_)) @xml-element.around

(pair
  value: (_) @entry.inside) @entry.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(formal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(reactive_array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
