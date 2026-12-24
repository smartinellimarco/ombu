; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (multi_line_comment)
  (single_line_comment)
] @injection.content
  (#set! injection.language "comment"))

; The rules of niri, `match app-id="^a"`. A pattern with a field inside its node never ends compiling.
((prop
  key: (identifier) @_name
  value: (value
    (string
      (string_fragment) @injection.content)))
  (#eq? @_name "app-id")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
