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
  (#set! injection.language "markdown"))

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
  (#set! injection.language "markdown"))

; ~r/.../
((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "R" "r")
  (#set! injection.language "regex"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "H" "LVN")
  (#set! injection.language "heex"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "E" "L")
  (#set! injection.language "eex"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#eq? @_name "F")
  (#set! injection.language "surface"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "J" "j")
  (#set! injection.language "json"))

((sigil
  (sigil_name) @_name
  (quoted_content) @injection.content)
  (#any-of? @_name "Z" "z")
  (#set! injection.language "zig"))
