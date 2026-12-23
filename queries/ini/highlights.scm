; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

(section_name
  (text) @markup.heading)

(setting_name) @variable.other.member

(setting_value) @string

((setting_value) @constant.numeric
  (#match? @constant.numeric "^\\s*-?[0-9]+(\\.[0-9]+)?\\s*$"))

((setting_value) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^\\s*([Tt]rue|[Ff]alse|[Yy]es|[Nn]o|[Oo]n|[Oo]ff)\\s*$"))

"=" @operator

[
  "["
  "]"
] @punctuation.bracket
