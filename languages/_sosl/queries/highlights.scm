; From nvim-treesitter (Apache-2.0).

(sobject_return
  (identifier) @type)

[
  (term)
  (term_separator_end)
  (term_separator_start)
] @string

(in_type) @constant.builtin

(with_snippet_expression
  "target_length" @variable.parameter)

[
  "DIVISION"
  "FIELDS"
  "FIND"
  "IN"
  "METADATA"
  "NETWORK"
  "PricebookId"
  "RETURNING"
  "SNIPPET"
  "SPELL_CORRECTION"
  (using_advanced_search)
  (using_phrase_search)
  (with_highlight)
] @keyword

(fields_expression
  "FIELDS" @function.builtin)

(set_comparison_operator
  "IN" @keyword.operator)
