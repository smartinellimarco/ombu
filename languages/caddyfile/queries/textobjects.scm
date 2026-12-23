; From Helix (MPL-2.0).

(global_options
  "{"
  .
  (_)* @class.inside
  "}") @class.around

[
  (named_route
    (block
      "{"
      .
      (_)* @function.inside
      "}"))
  (snippet_definition
    (block
      "{"
      .
      (_)* @function.inside
      "}"))
] @function.around

(site_block
  (block
    "{"
    .
    (_)* @class.inside
    "}")) @class.around

(directive
  name: (_)
  .
  (_)+ @entry.inside) @entry.around

[
  (argument)
  (network_address)
] @parameter.inside @parameter.around

(comment) @comment.inside

(comment)+ @comment.around
