; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))
((text) @injection.content
 (#set! injection.language "html")
 (#set! injection.written)
 (#set! injection.combined))

((function_call
  function: (identifier) @_function
  arguments: (argument_list
    .
    (interpreted_string_literal) @injection.content))
  (#eq? @_function "printf")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "go-format-string"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word, from its first sign to its last: `<a class={{ .x }}>`
([
  (template
    [
      "-}}"
      "{{"
      "{{-"
      "}}"
    ] @injection.word)
  (_
    alternative: [
      "-}}"
      "{{"
      "{{-"
      "}}"
    ] @injection.word)
  (_
    body: [
      "-}}"
      "{{"
      "{{-"
      "}}"
    ] @injection.word)
  (_
    consequence: [
      "-}}"
      "{{"
      "{{-"
      "}}"
    ] @injection.word)
  (_
    option: [
      "-}}"
      "{{"
      "{{-"
      "}}"
    ] @injection.word)
])

(template_action
  .
  _ @injection.word
  [
    "-}}"
    "}}"
  ] @injection.word)
