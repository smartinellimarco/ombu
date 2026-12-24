; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

; What is put in reads as a word: `<a class={{ x }}>`
(output_directive) @injection.word
