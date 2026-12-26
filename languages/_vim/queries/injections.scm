; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (comment)
  (line_continuation_comment)
] @injection.content
  (#set! injection.language "comment"))

((command
  name: (command_name) @_name
  [
    (heredoc
      (body) @injection.content)
    (arguments) @injection.content
  ])
  (#any-of? @_name "lua" "luado")
  (#set! injection.language "lua"))

((command
  name: (command_name) @_name
  [
    (heredoc
      (body) @injection.content)
    (arguments) @injection.content
  ])
  (#any-of? @_name "py" "py3" "pyt" "pyth" "pytho" "python" "python3" "pyx" "pythonx")
  (#set! injection.language "python"))

((command
  name: (command_name) @_name
  [
    (heredoc
      (body) @injection.content)
    (arguments) @injection.content
  ])
  (#any-of? @_name "rub" "ruby")
  (#set! injection.language "ruby"))

((command
  name: (command_name) @_name
  [
    (heredoc
      (body) @injection.content)
    (arguments) @injection.content
  ])
  (#any-of? @_name "pe" "per" "perl")
  (#set! injection.language "perl"))

; What is put in reads as a word
(interpolation) @injection.word
