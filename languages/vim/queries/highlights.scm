; inherits: _vim

(parameters
  (identifier) @variable.parameter)

(default_parameter
  name: (identifier) @variable.parameter)

(lambda_expression
  (identifier) @variable.parameter
  .
  [
    ","
    "->"
  ])

(function_declaration
  name: (identifier) @function)

(function_declaration
  name: (scoped_identifier
    (identifier) @function))

(function_declaration
  name: (field_expression
    field: (identifier) @function.method))

[
  "function"
  "endfunction"
] @keyword.function

[
  "range"
  "abort"
  "dict"
  "closure"
] @keyword

(spread) @punctuation.special

"#{" @punctuation.bracket

(shebang) @keyword.directive
