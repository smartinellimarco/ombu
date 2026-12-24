; inherits: _caddyfile

(global_options
  "{"
  .
  (_)* @class.inside
  "}") @class.around

[
  (named_route
    body: (block
      "{"
      .
      (_)* @function.inside
      "}"))
  (snippet_definition
    body: (block
      "{"
      .
      (_)* @function.inside
      "}"))
] @function.around

(site_block
  body: (block
    "{"
    .
    (_)* @class.inside
    "}")) @class.around
