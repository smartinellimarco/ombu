; From Helix (MPL-2.0).

([
  (doc_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

(heredoc
  (heredoc_lang) @injection.language
  (heredoc_content) @injection.content)
