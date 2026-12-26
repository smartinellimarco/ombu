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
  (#set! injection.language "html")
  (#set! injection.written))

; All the code is one program, and each piece of it a line
([
  (code_tag
    code: (tag_content) @injection.content)
  (line_code
    code: (line_content) @injection.content)
]
  (#set! injection.combined)
  (#set! injection.language "perl"))

(code_tag
  "<%" @injection.break)

(line_code
  "%" @injection.break)

; What is put in has no `;`, so it isn't a line of that program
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

; What is put in reads as a word: `<a class=<%= $x %>>`
[
  (expression_tag)
  (raw_expression_tag)
] @injection.word
