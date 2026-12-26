; inherits: php-only
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; All that is outside of the tags is one text
((text) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html")
  (#set! injection.written))

; What is put in reads as a word: `<a class=<?= $x ?>>`
((php_tag) @injection.word
  (#eq? @injection.word "<?="))
