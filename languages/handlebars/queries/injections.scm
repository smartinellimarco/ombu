; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

((comment) @injection.content
  (#set! injection.language "comment"))

; What is put in reads as a word: `<a class={{x}}>`
(mustache) @injection.word
