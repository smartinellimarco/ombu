; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

; %raw(`...`)
((extension_expression
  (extension_identifier) @_name
  (expression_statement
    (_
      (_) @injection.content)))
  (#any-of? @_name "raw" "ffi")
  (#set! injection.language "javascript"))

((extension_expression
  (extension_identifier) @_name
  (expression_statement
    (_
      (_) @injection.content)))
  (#any-of? @_name "graphql" "relay")
  (#set! injection.language "graphql"))

((extension_expression
  (extension_identifier) @_name
  (expression_statement
    (_
      (_) @injection.content)))
  (#any-of? @_name "sql")
  (#set! injection.language "sql"))

((extension_expression
  (extension_identifier) @_name
  (expression_statement
    (_) @injection.content))
  (#eq? @_name "re")
  (#set! injection.language "regex"))

((regex
  pattern: (regex_pattern) @injection.content)
  (#set! injection.language "regex"))

; What is put in reads as a word
(template_substitution) @injection.word
