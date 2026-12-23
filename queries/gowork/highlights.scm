; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  "replace"
  "go"
  "use"
] @keyword

"=>" @operator

(comment) @comment.line

[
  (go_version)
  (version)
] @string.special

(module_path) @string.special.url

(file_path) @string.special.path

[
  "("
  ")"
] @punctuation.bracket
