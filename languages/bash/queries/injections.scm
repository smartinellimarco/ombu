; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

((command
  name: (command_name
    (word) @_command)
  argument: (raw_string) @injection.content)
  (#match? @_command "^[gnm]?awk$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "awk"))

((regex) @injection.content
  (#set! injection.language "regex"))

((command
  name: (command_name
    (word) @_command)
  argument: (raw_string) @injection.content)
  (#any-of? @_command "jq" "jaq" "yq" "gojq")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "jq"))

((command
  name: (command_name
    (word) @_command)
  argument: (string
    (string_content) @injection.content))
  (#any-of? @_command "jq" "jaq" "yq" "gojq")
  (#set! injection.language "jq"))

; python3 -c '...', by the name of the program
((command
  name: (command_name
    (word) @injection.language)
  argument: (word) @_flag
  .
  argument: (raw_string) @injection.content)
  (#any-of? @injection.language
    "bash" "fish" "lua" "node" "perl" "python" "python3" "ruby" "sh" "zsh")
  (#any-of? @_flag "-c" "-e")
  (#offset! @injection.content 0 1 0 -1))

; <<SQL, by the word that ends it
(heredoc_redirect
  (heredoc_body) @injection.content
  (heredoc_end) @injection.language)

((command
  name: (command_name
    (word) @_command)
  argument: (concatenation
    (word)
    (raw_string) @injection.content))
  (#eq? @_command "alias")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((command
  name: (command_name
    (word) @_command)
  argument: (concatenation
    (word)
    (string
      (string_content) @injection.content)))
  (#eq? @_command "alias")
  (#set! injection.language "bash"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (raw_string) @injection.content)
  (#any-of? @_command "eval" "trap")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (string
    (string_content) @injection.content))
  (#any-of? @_command "eval" "trap")
  (#set! injection.language "bash"))

; printf '%d' 1, and with `-v name` before
((command
  name: (command_name
    (word) @_command)
  .
  argument: (raw_string) @injection.content)
  (#eq? @_command "printf")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "printf"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (string
    (string_content) @injection.content))
  (#eq? @_command "printf")
  (#set! injection.language "printf"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (word) @_into
  .
  (_)
  .
  argument: (raw_string) @injection.content)
  (#eq? @_command "printf")
  (#eq? @_into "-v")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "printf"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (word) @_into
  .
  (_)
  .
  argument: (string
    (string_content) @injection.content))
  (#eq? @_command "printf")
  (#eq? @_into "-v")
  (#set! injection.language "printf"))
