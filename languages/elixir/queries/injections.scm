; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; @doc "..."
((unary_operator
  operator: "@"
  operand: (call
    target: (identifier) @_name
    (arguments
      [
        (sigil
          (quoted_content) @injection.content)
        (string
          (quoted_content) @injection.content)
      ])))
  (#any-of? @_name "doc" "moduledoc" "shortdoc" "typedoc")
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

; attr :a, :string, doc: "..."
((call
  target: (identifier) @_name
  (arguments
    (keywords
      (pair
        key: (keyword) @_key
        value: (string
          (quoted_content) @injection.content)))))
  (#any-of? @_name "attr" "slot")
  (#eq? @_key "doc: ")
  (#set! injection.language "markdown")
  (#set! injection.combined "parent"))

; ~r/.../
((sigil
  (sigil_name) @_name
  [
    (escape_sequence)
    (quoted_content)
  ] @injection.content)
  (#any-of? @_name "R" "r")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "H" "LVN")
  (#set! injection.language "heex")
  (#set! injection.combined "parent"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "E" "L")
  (#set! injection.language "eex")
  (#set! injection.combined "parent"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#eq? @_name "F")
  (#set! injection.language "surface")
  (#set! injection.combined "parent"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "J" "j")
  (#set! injection.language "json")
  (#set! injection.combined "parent"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "Z" "z")
  (#set! injection.language "zig")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
