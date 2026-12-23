; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(glimmer_template_tag_name) @tag

[
  (glimmer_opening_tag
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (glimmer_closing_tag
    [
      "</"
      ">"
    ] @punctuation.bracket)
]
