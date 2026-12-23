[
  (new_rule)
  (old_rule)
  (production_group)
  (seq_expression)
  (source_file)
] @local.scope

(old_rule
  (symbol)
  "("
  (symbol
    (_) @local.definition.variable.parameter))

(new_rule
  "("
  (symbol
    (_) @local.definition.variable.parameter))

(symbol
  (_) @local.reference)
