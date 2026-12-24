; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment_tag) @injection.content
  (#set! injection.language "comment"))

((content) @injection.content
  (#not-has-parent? @injection.content "frontmatter")
  (#set! injection.combined)
  (#set! injection.language "html"))

((raw_content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

(frontmatter
  (content) @injection.content
  (#set! injection.language "yaml"))

; What is put in reads as a word: `<a class={{ x }}>`
(expression_tag) @injection.word
