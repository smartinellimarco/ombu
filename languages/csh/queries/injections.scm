((comment) @injection.content
  (#set! injection.language "comment"))

; awk -F ',' '{ print $1 }'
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

; python3 -c '...', by the name of the program
((command
  name: (command_name
    (word) @injection.language)
  argument: (word) @_flag
  .
  argument: (raw_string) @injection.content)
  (#any-of? @injection.language
    "bash" "csh" "fish" "lua" "node" "perl" "python" "python3" "ruby" "sh" "tcsh" "zsh")
  (#any-of? @_flag "-c" "-e")
  (#offset! @injection.content 0 1 0 -1))

; alias ll 'ls -l'
((alias_command
  argument: (raw_string) @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "csh"))

((alias_command
  argument: (string
    (string_content) @injection.content))
  (#set! injection.language "csh")
  (#set! injection.combined "parent"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (raw_string) @injection.content)
  (#eq? @_command "eval")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "csh"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (string
    (string_content) @injection.content))
  (#eq? @_command "eval")
  (#set! injection.language "csh")
  (#set! injection.combined "parent"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: [
    (raw_string) @injection.content
    (string) @injection.content
  ])
  (#eq? @_command "printf")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "printf"))

; <<SQL, by the word that ends it
((heredoc_body
  (heredoc_content) @injection.content
  (heredoc_end) @injection.language)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))

; What is put in reads as a word
[
  (command_substitution)
  (expansion)
] @injection.word
