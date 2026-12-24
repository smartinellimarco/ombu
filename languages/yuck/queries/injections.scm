; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((function_call
  name: (ident) @_name
  .
  (simplexpr)
  .
  (simplexpr
    (string
      (string_fragment) @injection.content)))
  (#any-of? @_name "captures" "matches" "replace" "search")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((function_call
  name: (ident) @_name
  .
  (simplexpr)
  .
  (simplexpr
    (string
      (string_fragment) @injection.content)))
  (#eq? @_name "jq")
  (#set! injection.language "jq")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(string_interpolation) @injection.word
