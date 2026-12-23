; From Helix (MPL-2.0).

((comment_tag
  (tag_content) @injection.content)
  (#set! injection.language "comment"))

((line_comment
  (line_content) @injection.content)
  (#set! injection.language "comment"))

([
  (non_directive_text) @injection.content
  (content_line
    (newline) @injection.content)
]
  (#set! injection.combined)
  (#set! injection.language "html"))

; What the code opens, more code closes
((code_tag
  code: (tag_content) @injection.content)
  (#set! injection.combined)
  (#set! injection.language "perl"))

((directive_line
  (line_code
    code: (line_content) @injection.content)
  (newline) @injection.content)
  (#set! injection.combined)
  (#set! injection.language "perl"))

([
  (expression_tag
    code: (tag_content) @injection.content)
  (line_expression
    code: (line_content) @injection.content)
  (line_raw_expression
    code: (line_content) @injection.content)
  (raw_expression_tag
    code: (tag_content) @injection.content)
]
  (#set! injection.language "perl"))
