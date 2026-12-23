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
  (#set! injection.language "regex"))

((function_call
  name: (ident) @_name
  .
  (simplexpr)
  .
  (simplexpr
    (string
      (string_fragment) @injection.content)))
  (#eq? @_name "jq")
  (#set! injection.language "jq"))
