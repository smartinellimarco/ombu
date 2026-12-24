; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; The scripts of a task
((setting
  key: (key) @_key
  value: (_
    (string_content) @injection.content))
  (#match? @_key "^script$|-script$|^script-")
  (#set! injection.combined "parent")
  (#set! injection.language "bash"))

; The templates of a file are one
([
  (jinja2_comment)
  (jinja2_expression)
  (jinja2_statement)
] @injection.content
  (#set! injection.language "jinja")
  (#set! injection.combined))

; What is put in reads as a word
(jinja2_expression) @injection.word
