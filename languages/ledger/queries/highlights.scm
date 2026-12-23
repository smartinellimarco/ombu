; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (date)
  (effective_date)
  (time)
] @constant.numeric

(interval) @constant

(status) @operator

(code) @label

[
  (account)
  (alias_subdirective)
] @variable

(payee) @string

(query) @string.regexp

; Amounts
[
  (negative_quantity)
  (quantity)
] @constant.numeric.float

(commodity) @type

; Directives
[
  "C"
  "D"
  "I"
  "N"
  "O"
  "P"
  "Y"
  "account"
  "alias"
  "assert"
  "bucket"
  "check"
  "commodity"
  "def"
  "default"
  "eval"
  "format"
  "nomarket"
  "note"
  "payee"
  "tag"
  "test"
  "uuid"
  "year"
] @keyword

"include" @keyword.control.import

(filename) @string.special.path

(option) @keyword.directive

(option_value) @string

(check_in
  "i" @keyword)

; Signs
[
  "*"
  "+"
  "-"
  "/"
  "="
  "@"
  "@@"
  "~"
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "{{"
  "}"
  "}}"
] @punctuation.bracket

[
  (comment)
  (note)
  (note_subdirective)
] @comment.line

[
  (block_comment)
  (test)
] @comment.block
