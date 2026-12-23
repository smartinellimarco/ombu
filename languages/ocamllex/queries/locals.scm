[
  (lexer_case)
  (lexer_definition)
  (lexer_entry)
] @local.scope

(named_regexp
  name: (regexp_name) @local.definition.constant)

(aliased_regexp
  "as"
  (regexp_name) @local.definition.variable)

(regexp_name) @local.reference
