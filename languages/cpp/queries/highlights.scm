; inherits: c,_cpp
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(lambda_specifier) @keyword.storage.modifier

[
  "import"
  "export"
  "module"
] @keyword.control.import

"^^" @operator

[
  "[:"
  ":]"
] @punctuation.bracket
