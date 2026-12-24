; inherits: _jinja

[
  (component)
  (component_definition
    body: (block))
  (component_statement
    body: (block))
] @indent

(component
  "/>" @outdent)

(component_statement
  "{%" @outdent
  .
  "</")
