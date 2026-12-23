; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; {%html|...|}
(quoted_extension
  (attribute_id) @injection.language
  (quoted_string_content) @injection.content)

(quoted_item_extension
  (attribute_id) @injection.language
  (quoted_string_content) @injection.content)
