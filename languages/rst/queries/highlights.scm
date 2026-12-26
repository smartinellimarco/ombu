; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(title) @markup.heading

(section
  "adornment" @markup.heading.marker)

; Lists
(bullet_list
  (list_item
    "bullet" @markup.list.unnumbered))

(enumerated_list
  (list_item
    "bullet" @markup.list.numbered))

(list_item
  (term) @markup.bold)

[
  (attribution)
  (classifier)
] @markup.italic

(field
  (field_name) @variable.other.member)

(options
  (field
    (field_name) @variable.parameter))

; -a, --long=argument
(option
  (name) @variable.parameter)

(option
  "=" @operator)

(option
  (argument) @markup.italic)

(option_group
  "," @punctuation.delimiter)

; Tables
[
  "|"
  "border"
] @punctuation.special

(header
  (row
    (cell) @markup.heading))

; Text
(emphasis) @markup.italic

(strong) @markup.bold

[
  (interpreted_text)
  (literal)
] @markup.raw.inline

[
  (doctest_block)
  (literal_block)
] @markup.raw.block

((interpreted_text
  (role) @_role) @markup.italic
  (#any-of? @_role ":emphasis:" ":title-reference:" ":title:" ":t:"))

((interpreted_text
  (role) @_role) @markup.bold
  (#eq? @_role ":strong:"))

(role) @function.macro

; Links, notes, and what they name
(reference) @markup.link.text

(standalone_hyperlink) @markup.link.url

[
  (citation_reference)
  (footnote_reference)
  (inline_target)
  (substitution_reference)
] @markup.link.label

(target
  name: (name) @markup.link.label)

(target
  link: (link) @markup.link.url)

[
  (citation
    name: (label) @markup.link.label)
  (footnote
    name: (label) @markup.link.label)
  (substitution_definition
    name: (substitution) @markup.link.label)
]

; .. type:: arguments
(directive
  name: (type) @function.macro)

((directive
  name: (type) @keyword.control.import)
  (#any-of? @keyword.control.import "include" "literalinclude"))

((directive
  name: (type) @_type
  body: (body
    (arguments) @string.special.path))
  (#any-of? @_type "figure" "image" "include" "literalinclude"))

((directive
  name: (type) @_type
  body: (body
    (arguments) @label))
  (#any-of? @_type "code" "code-block" "highlight" "raw" "sourcecode"))

((directive
  name: (type) @_type
  body: (body
    (content) @markup.raw.block))
  (#any-of? @_type "code" "code-block" "math" "raw" "sourcecode"))

[
  ".."
  "::"
  "__"
  (transition)
] @punctuation.special

(comment) @comment.line

(comment
  ".." @comment.line)
