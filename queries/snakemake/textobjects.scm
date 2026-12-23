; inherits: python
[
  (checkpoint_definition
    body: (_) @class.inside)
  (module_definition
    body: (_) @class.inside)
  (rule_definition
    body: (_) @class.inside)
] @class.around

(directive
  [
    arguments: (_) @entry.inside
    body: (_) @entry.inside
  ]) @entry.around

(directive_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
