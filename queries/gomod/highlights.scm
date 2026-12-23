; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  "ignore"
  "require"
  "replace"
  "go"
  "toolchain"
  "tool"
  "exclude"
  "retract"
  "module"
] @keyword

"=>" @operator

(comment) @comment.line

[
  (go_version)
  (version)
] @string.special

(module_path) @string.special.url

(file_path) @string.special.path

(toolchain_name) @string.special

(tool) @string.special.url

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

"," @punctuation.delimiter
