; From Helix (MPL-2.0).

([
  (block_comment)
  (comment)
] @injection.content
  (#set! injection.language "comment"))

; A `// language=json` above the string names what it holds
(multiline_string_literal
  (multiline_language_directive
    language: (multiline_language) @injection.language)
  (multiline_language_content) @injection.content
  (multiline_string_fragment
    (multiline_string_content) @injection.content)*)
