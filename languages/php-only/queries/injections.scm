; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; <<<SQL ... SQL. A HELP is what a command says of itself
((heredoc
  value: (heredoc_body
    (string_content) @injection.content)
  end_tag: (heredoc_end) @injection.language)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))

((nowdoc
  value: (nowdoc_body
    (nowdoc_string) @injection.content)
  end_tag: (heredoc_end) @injection.language)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))

((function_call_expression
  function: (name) @_function
  arguments: (arguments
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#match? @_function "^preg_")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((function_call_expression
  function: (name) @_function
  arguments: (arguments
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#any-of? @_function "exec" "passthru" "popen" "proc_open" "shell_exec" "system")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((shell_command_expression
  (string_content) @injection.content)
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((function_call_expression
  function: (name) @_function
  arguments: (arguments
    (_)
    (argument
      (_
        (string_content) @injection.content))))
  (#match? @_function "^mysqli_")
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))

((member_call_expression
  name: (name) @_function
  arguments: (arguments
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#any-of? @_function "prepare" "query")
  (#set! injection.language "sql")
  (#set! injection.combined "parent"))

; sprintf('%d', $n)
((function_call_expression
  function: (name) @_name
  arguments: (arguments
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#any-of? @_name "printf" "sprintf" "vprintf" "vsprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; fprintf($out, '%d', $n)
((function_call_expression
  function: (name) @_name
  arguments: (arguments
    .
    (_)
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#any-of? @_name "fprintf" "sscanf" "vfprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; /** ... */
((comment) @injection.content
  (#match? @injection.content "^/[*][*][^*/]")
  (#set! injection.language "phpdoc"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word: `$a`, `{$a->b}`, `${a}`
([
  (encapsed_string
    [
      (expression)
      "{"
      "}"
    ] @injection.word)
  (heredoc_body
    [
      (expression)
      "{"
      "}"
    ] @injection.word)
  (shell_command_expression
    [
      (expression)
      "{"
      "}"
    ] @injection.word)
])
