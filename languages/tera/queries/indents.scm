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

; What is left open
(ERROR
  "{%"
  .
  "<" @opener
  .
  (component_name)
  ">") @indent @extend

((ERROR
  (tag_name) @opener
  .
  (_)) @indent @extend
  (#eq? @opener "component"))
