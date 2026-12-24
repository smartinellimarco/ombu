; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; <<JSON ... JSON
(heredoc_template
  [
    (template_literal) @injection.content
    (template_directive)
    (template_interpolation)
  ]+
  (heredoc_identifier) @injection.language)

; What is put in reads as a word
(template_interpolation) @injection.word
