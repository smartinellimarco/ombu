; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

((string_literal
  (content) @injection.content)
  .
  [
    (abstract_definition)
    (assignment)
    (const_statement)
    (function_definition)
    (macro_definition)
    (module_definition)
    (open_tuple)
    (primitive_definition)
    (struct_definition)
  ]
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

([
  (source_file
    (string_literal
      (content) @injection.content)
    .
    [
      (call_expression)
      (identifier)
      (unary_expression)
    ])
  (block
    (string_literal
      (content) @injection.content)
    .
    [
      (call_expression)
      (identifier)
      (unary_expression)
    ])
]
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

((macrocall_expression
  (macro_identifier
    (identifier) @_name)
  [
    (macro_argument_list
      .
      (string_literal
        (content) @injection.content))
    (argument_list
      .
      (string_literal
        (content) @injection.content))
  ])
  (#eq? @_name "doc")
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

((command_literal
  (content) @injection.content)
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((prefixed_string_literal
  prefix: (identifier) @_prefix
  (content) @injection.content)
  (#eq? @_prefix "r")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((prefixed_string_literal
  prefix: (identifier) @_prefix
  (content) @injection.content)
  (#eq? @_prefix "md")
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

; html"..."
((prefixed_string_literal
  prefix: (identifier) @injection.language
  (content) @injection.content)
  (#any-of? @injection.language "html" "js" "json" "sql" "toml")
  (#set! injection.combined "parent"))

; @printf("%d", n)
((macrocall_expression
  (macro_identifier
    (identifier) @_name)
  [
    (argument_list
      .
      (string_literal
        (content) @injection.content))
    (macro_argument_list
      .
      (string_literal
        (content) @injection.content))
  ])
  (#any-of? @_name "printf" "sprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(string_interpolation) @injection.word
