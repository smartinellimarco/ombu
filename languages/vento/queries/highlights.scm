; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(function_tag_start
  (identifier) @function)

(parameter
  name: (identifier) @variable.parameter)

[
  (fragment_tag_start
    (identifier) @label)
  (slot_tag_start
    (identifier) @label)
  (default_tag_start
    (identifier) @label)
]

; Keywords
[
  "default"
  "echo"
  "export"
  "import"
  "include"
  "layout"
  "set"
  "slot"
  "fragment"
] @keyword

[
  "from"
  "import"
  "include"
  "layout"
] @keyword.control.import

[
  "async"
  "function"
] @keyword.function

[
  "await"
  "for"
  "of"
] @keyword.control.repeat

[
  "if"
  "else"
] @keyword.control.conditional

; An end is of what it ends
[
  (default_tag_end)
  (export_tag_end)
  (fragment_tag_end)
  (set_tag_end)
  (slot_tag_end)
] @keyword

(layout_tag_end) @keyword.control.import

(function_tag_end) @keyword.function

(for_tag_end) @keyword.control.repeat

[
  (else_tag)
  (if_tag_end)
] @keyword.control.conditional

; Signs
[
  "{{"
  "{{-"
  "{{>"
  "-}}"
  "}}"
] @punctuation.special

[
  "="
  "|>"
] @operator

"," @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(front_matter_delimiter) @punctuation.special

(comment) @comment.block

[
  "{{#"
  "#}}"
] @comment.block
