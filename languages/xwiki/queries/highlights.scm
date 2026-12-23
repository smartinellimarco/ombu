; From Helix (MPL-2.0).

(h1) @markup.heading.1

(h2) @markup.heading.2

(h3) @markup.heading.3

(h4) @markup.heading.4

(h5) @markup.heading.5

(h6) @markup.heading.6

[
  "="
  "=="
  "==="
  "===="
  "====="
  "======"
] @markup.heading.marker

(strong) @markup.bold

(em) @markup.italic

(underline) @markup.underline

(strikethrough) @markup.strikethrough

[
  (monospace)
  (verbatim)
] @markup.raw.inline

(link) @markup.link.url

(block_quote) @markup.quote

(horizontal_line) @punctuation.special

; Macros
(macro_name) @function.macro

(param_name) @attribute

(string) @string

(macro_content) @none

[
  "/}}"
  "{{"
  "{{/"
  "{{{"
  "}}"
  "}}}"
] @punctuation.bracket

(macro
  "macro_end" @function.macro)

[
  (parameters_close)
  (parameters_open)
] @punctuation.bracket

[
  (macro_param
    "=" @operator)
  (parameters
    "=" @operator)
]
