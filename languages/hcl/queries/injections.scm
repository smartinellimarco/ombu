; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; <<JSON ... JSON
((heredoc_template
  (template_literal) @injection.content
  (heredoc_identifier) @injection.language)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))

; What is put in reads as a word
(template_interpolation) @injection.word

; What a template puts in on a line of its own is no name here
((config_file)
  (#set! injection.alone "break"))
