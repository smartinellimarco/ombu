; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((headline
  item: (item) @markup.heading.1) @markup.heading.marker
  (#match? @markup.heading.marker "^[*#]{1}[^*#]"))

((headline
  item: (item) @markup.heading.2) @markup.heading.marker
  (#match? @markup.heading.marker "^[*#]{2}[^*#]"))

((headline
  item: (item) @markup.heading.3) @markup.heading.marker
  (#match? @markup.heading.marker "^[*#]{3}[^*#]"))

((headline
  item: (item) @markup.heading.4) @markup.heading.marker
  (#match? @markup.heading.marker "^[*#]{4}[^*#]"))

((headline
  item: (item) @markup.heading.5) @markup.heading.marker
  (#match? @markup.heading.marker "^[*#]{5}[^*#]"))

((headline
  item: (item) @markup.heading.6) @markup.heading.marker
  (#match? @markup.heading.marker "^[*#]{6}[^*#]"))

(date) @constant.numeric

(txn) @keyword

[
  (flag)
  (optflag)
] @operator

(account) @variable

(currency) @type

(key) @variable.other.member

[
  (narration)
  (payee)
  (string)
] @string

(include
  (string) @string.special.path)

(plugin
  .
  (string) @namespace)

[
  (link)
  (tag)
] @label

(number) @constant.numeric.float

(bool) @constant.builtin.boolean

"NULL" @constant.builtin

[
  "balance"
  "close"
  "commodity"
  "custom"
  "document"
  "event"
  "note"
  "open"
  "option"
  "pad"
  "popmeta"
  "poptag"
  "price"
  "pushmeta"
  "pushtag"
  "query"
] @keyword

[
  "include"
  "plugin"
] @keyword.control.import

[
  (asterisk)
  (at)
  (atat)
  (minus)
  (plus)
  (slash)
  "~"
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "{{"
  "}"
  "}}"
] @punctuation.bracket

(comment) @comment.line
