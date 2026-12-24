; inherits: python
[
  (module_definition
    body: (module_body) @class.inside)
  (rule_definition
    body: (rule_body) @class.inside)
  (rule_import
    body: (rule_body) @class.inside)
] @class.around

(directive
  [
    arguments: (_) @entry.inside
    body: (_) @entry.inside
  ]) @entry.around

(directive_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
