; inherits: c
; From Helix (MPL-2.0).

; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((preproc_arg) @injection.content
  (#set! injection.language "slang")
  (#set! injection.include-children))

; R"sql(select 1)sql"
(raw_string_literal
  delimiter: (raw_string_delimiter) @injection.language
  (raw_string_content) @injection.content)
