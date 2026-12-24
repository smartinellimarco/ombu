; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#match? @injection.content "^[{]#")
  (#set! injection.language "comment"))

; Lines that start with # or ## are text, unless the project says otherwise
([
  (content)
  (inline)
  (raw_body)
] @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

((comment) @injection.content
  (#match? @injection.content "^##")
  (#set! injection.combined)
  (#set! injection.language "html"))

; What is put in reads as a word: `<a class={{ x }}>`
(render_expression) @injection.word
