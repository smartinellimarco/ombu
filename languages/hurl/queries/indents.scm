; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (json_array)
  (json_object)
  (xml_tag)
] @indent

[
  "]"
  "}"
] @outdent

(multiline_string) @opaque

(xml_close_tag) @outdent
