; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((content) @injection.content
  (#set! injection.language "html")
  (#set! injection.written)
  (#set! injection.combined))

((code) @injection.content
  (#set! injection.language "javascript"))

((front_matter_content) @injection.content
  (#set! injection.language "yaml"))

; What is put in reads as a word: `<a class={{ x }}>`
(tag) @injection.word
