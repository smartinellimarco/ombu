; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

; awk '{ print $1 }' and awk -F ',' '{ print $1 }'
((command
  name: (command_name
    (word) @_command)
  .
  argument: (raw_string) @injection.content)
  (#match? @_command "^[gnm]?awk$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "awk"))

((command
  name: (command_name
    (word) @_command)
  (_) @_before
  .
  argument: (raw_string) @injection.content)
  (#match? @_command "^[gnm]?awk$")
  (#not-any-of? @_before "-F" "-f" "-v")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "awk"))

; What `${a#*/}` has is a glob
((binary_expression
  operator: "=~"
  right: (regex) @injection.content)
  (#not-match? @injection.content "[`\"']|[$][\\w({*@]")
  (#set! injection.language "regex"))

((command
  name: (command_name
    (word) @_command)
  argument: (raw_string) @injection.content)
  (#any-of? @_command "jq" "jaq" "yq" "gojq")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "jq"))

; Between double quotes it can be only a piece of it, or a file after it
((command
  name: (command_name
    (word) @_command)
  .
  argument: (word)*
  .
  argument: (string
    .
    (string_content) @injection.content
    .))
  (#any-of? @_command "jq" "jaq" "yq" "gojq")
  (#not-match? @injection.content "\\\\")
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

; <<SQL, by the word that ends it. A HELP is what a command says of itself, and one letter says nothing
((heredoc_body
  (heredoc_content) @injection.content
  (heredoc_end) @injection.language)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))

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
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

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
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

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
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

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
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; What is put in reads as a word
[
  (command_substitution)
  (expansion)
  (simple_expansion)
] @injection.word

; \$ is a $ of what the string has
(string
  (escape_sequence) @injection.escape)
