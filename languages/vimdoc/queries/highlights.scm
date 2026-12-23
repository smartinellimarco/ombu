; From nvim-treesitter (Apache-2.0).

(h1
  [
    (delimiter)
    (heading)
  ] @markup.heading.1)

(h2
  [
    (delimiter)
    (heading)
  ] @markup.heading.2)

(h3
  (heading) @markup.heading.3)

(column_heading
  [
    (delimiter)
    (heading)
  ] @markup.heading.4)

; *a-tag*
(tag) @label

; |a-tag|, 'option' and :command
[
  (optionlink)
  (taglink)
] @markup.link.text

(url) @markup.link.url

(codespan) @markup.raw.inline

(codeblock
  (code) @markup.raw.block)

(codeblock
  ">" @punctuation.special)

(codeblock
  (language) @label)

[
  (block
    "<" @punctuation.special)
  (line_li
    "<" @punctuation.special)
]

((prefix) @markup.list.unnumbered
  (#match? @markup.list.unnumbered "^[^0-9]"))

((prefix) @markup.list.numbered
  (#match? @markup.list.numbered "^[0-9]"))

(argument) @variable.parameter

; <CR> and CTRL-W
(keycode) @string.special

(note) @info

((note) @warning
  (#match? @warning "^(W|D)"))

(modeline) @keyword.directive
