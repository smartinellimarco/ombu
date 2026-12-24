; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((command
  name: (word) @_command
  argument: [
    (double_quote_string)
    (single_quote_string)
  ] @injection.content)
  (#any-of? @_command "jaq" "jq")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "jq"))

((command
  name: (word) @_command
  argument: (word) @_flag
  .
  argument: [
    (double_quote_string)
    (single_quote_string)
  ] @injection.content)
  (#eq? @_command "fish")
  (#match? @_flag "^-.*c$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "fish"))

((command
  name: (word) @_command
  argument: (word) @_flag
  .
  argument: [
    (double_quote_string)
    (single_quote_string)
  ] @injection.content)
  (#any-of? @_command "bash" "sh")
  (#match? @_flag "^-.*c$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((command
  name: (word) @_command
  argument: (word) @_flag
  .
  argument: [
    (double_quote_string)
    (single_quote_string)
  ] @injection.content)
  (#eq? @_command "nu")
  (#match? @_flag "^-.*c$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "nu"))

((command
  name: (word) @_command
  argument: (word) @_flag
  .
  argument: [
    (double_quote_string)
    (single_quote_string)
  ] @injection.content)
  (#any-of? @_command "python" "python3")
  (#match? @_flag "^-c$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "python"))

((command
  name: (word) @_command
  argument: [
    (double_quote_string)
    (single_quote_string)
  ] @injection.content)
  (#any-of? @_command "awk" "gawk")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "awk"))

; What is put in reads as a word
[
  (command_substitution)
  (variable_expansion)
] @injection.word
