; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (paired_comment)
  (unpaired_comment)
] @injection.content
  (#set! injection.language "comment"))

((content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

; What is put in reads as a word: `<a class={{ x }}>`
(template
  "{{" @injection.word)
