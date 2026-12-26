; inherits: _vim

([
  (vim9_block)
  (vim9_definition)
] @injection.content
  (#set! injection.language "vim9"))

((command
  name: (command_name) @_name
  arguments: (arguments) @injection.content)
  (#any-of? @_name "vim9" "vim9c" "vim9cm" "vim9cmd")
  (#set! injection.language "vim9"))

; The scripts that the tests of Vim write
((heredoc
  (body) @injection.content)
  (#match? @injection.content "^\\s*vim9script")
  (#set! injection.language "vim9"))
