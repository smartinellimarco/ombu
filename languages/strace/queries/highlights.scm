; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.block

[
  "by"
  "exited"
  "killed"
  "with"
  "<unfinished ...>"
  "<..."
  "resumed>"
] @keyword

[
  (errorDescription)
  (errorName)
] @keyword.control.exception

(syscall) @function.builtin

(value) @constant

(macro) @function.macro

(dictKey) @variable.other.member

[
  (integer)
  (pointer)
] @constant.numeric.integer

(string) @string

"NULL" @constant.builtin

[
  "&&"
  "*"
  "="
  "=="
  "=>"
  "|"
] @operator

[
  "+++"
  "---"
  "..."
  "~"
] @punctuation.special

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

"," @punctuation.delimiter
