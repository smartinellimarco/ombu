; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((call_expression
  callee: (scoped_type_identifier
    path: (identifier) @_module
    name: (identifier) @_name)
  .
  "("
  .
  [
    (raw_string
      (raw_string_content) @injection.content)
    (string
      (string_content) @injection.content)
  ])
  (#eq? @_module "regex")
  (#eq? @_name "compile")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
