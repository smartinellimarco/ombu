(class_declaration
  (class_body
    "{"
    .
    (_)* @class.inside
    "}")) @class.around

(entity_declaration
  (entity_body
    "{"
    .
    (_)* @class.inside
    "}")) @class.around

([
  (element
    (block
      "{"
      .
      (_)* @class.inside
      "}"))
  (namespace
    (block
      "{"
      .
      (_)* @class.inside
      "}"))
  (requirement
    (block
      "{"
      .
      (_)* @class.inside
      "}"))
  (state_declaration
    (block
      "{"
      .
      (_)* @class.inside
      "}"))
]) @class.around

(subgraph
  [
    (actor)
    (chain)
    (class_def_statement)
    (class_statement)
    (click_statement)
    (connector)
    (description)
    (direction_statement)
    (embedded_diagram)
    (entity_declaration)
    (json_declaration)
    (link_style_statement)
    (note)
    (relationship)
    (style_statement)
    (subgraph)
  ]* @class.inside
  "end") @class.around

(member
  (method)) @function.around

; Shop.buy(item) { … }
(zenuml_line
  .
  (name)
  (arguments)
  .
  (block
    "{"
    .
    (_)* @function.inside
    "}")) @function.around

(rule
  name: (_)
  (operator)
  .
  (_)* @function.inside) @function.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(named_argument
  (string) @entry.inside) @entry.around

(option
  value: (_) @entry.inside) @entry.around

(pair
  value: (_) @entry.inside) @entry.around

(style
  name: (_)
  .
  (_)* @entry.inside) @entry.around

[
  (attribute)
  (class_member)
  (field)
  (period)
  (point)
  (row)
  (slice)
  (task)
] @entry.inside @entry.around

(class_body
  (member) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
