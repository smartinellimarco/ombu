; From Helix (MPL-2.0).

((headline
  (stars) @markup.heading.marker) @markup.heading.1
  (#eq? @markup.heading.marker "*"))

((headline
  (stars) @markup.heading.marker) @markup.heading.2
  (#eq? @markup.heading.marker "**"))

((headline
  (stars) @markup.heading.marker) @markup.heading.3
  (#eq? @markup.heading.marker "***"))

((headline
  (stars) @markup.heading.marker) @markup.heading.4
  (#eq? @markup.heading.marker "****"))

((headline
  (stars) @markup.heading.marker) @markup.heading.5
  (#eq? @markup.heading.marker "*****"))

((headline
  (stars) @markup.heading.marker) @markup.heading.6
  (#eq? @markup.heading.marker "******"))

((item
  .
  (expr) @keyword)
  (#any-of? @keyword "CANCELLED" "DONE" "FIXME" "NEXT" "STARTED" "TODO" "WAITING"))

(tag_list
  (tag) @label)

(tag_list
  ":" @punctuation.delimiter)

; #+title: a
(directive
  name: (_) @keyword.directive
  value: (_)? @string)

[
  "#+"
  "#+tblfm:"
] @keyword.directive

; Blocks and drawers
(block
  contents: (_) @markup.raw.block)

(dynamic_block
  contents: (_) @markup.raw.block)

(latex_env) @markup.raw.block

[
  "#+begin_"
  "#+begin:"
  "#+end_"
  "#+end:"
] @keyword.directive

[
  (block
    name: (_) @keyword.directive)
  (block
    end_name: (_) @keyword.directive)
  (dynamic_block
    name: (_) @keyword.directive)
]

(block
  parameter: (_) @string)

((block
  name: (_) @_name
  .
  parameter: (_) @label)
  (#any-of? @_name "SRC" "export" "EXPORT" "src"))

((block
  parameter: (_) @attribute)
  (#match? @attribute "^:"))

[
  "\\begin{"
  "\\end{"
] @keyword

(latex_env
  (name) @label)

[
  ":properties:"
  ":end:"
] @keyword.directive

(drawer
  name: (_) @keyword.directive)

(property
  name: (_) @attribute
  value: (_)? @string)

; Plans
(entry_name) @keyword

(timestamp) @string.special

[
  (date)
  (day)
  (delay)
  (duration)
  (repeat)
  (time)
] @constant.numeric

; Lists
(bullet) @markup.list.unnumbered

((bullet) @markup.list.numbered
  (#match? @markup.list.numbered "^[0-9a-zA-Z]"))

(checkbox) @markup.list.unchecked

((checkbox
  status: (_) @_status) @markup.list.checked
  (#any-of? @_status "X" "x"))

; Tables
[
  (row
    "|" @punctuation.special)
  (cell
    "|" @punctuation.special)
]

(hr) @punctuation.special

; *bold* /italic/ _underline_ +strike+ ~code~ =verbatim=
((expr) @markup.bold
  (#match? @markup.bold "^[*].+[*][.,:;!?)]*$"))

((expr) @markup.italic
  (#match? @markup.italic "^/.+/[.,:;!?)]*$"))

((expr) @markup.underline
  (#match? @markup.underline "^_.+_[.,:;!?)]*$"))

((expr) @markup.strikethrough
  (#match? @markup.strikethrough "^[+].+[+][.,:;!?)]*$"))

((expr) @markup.raw.inline
  (#match? @markup.raw.inline "^(~.+~|=.+=)[.,:;!?)]*$"))

((expr) @markup.link.url
  (#match? @markup.link.url "^(\\[\\[|https?://)"))

((expr) @markup.link.label
  (#match? @markup.link.label "^\\[fn:"))

(fndef
  label: (_) @markup.link.label)

(comment) @comment.line
