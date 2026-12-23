; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; All that is outside of the tags is one text
((text) @injection.content
  (#set! injection.combined)
  (#set! injection.language "html"))

((comment) @injection.content
  (#set! injection.language "comment"))

; <<<SQL ... SQL
(heredoc
  value: (heredoc_body
    [
      (string_content) @injection.content
      (escape_sequence)
      (variable_name)
      (_)
    ]+)
  end_tag: (heredoc_end) @injection.language)

(nowdoc
  value: (nowdoc_body
    (nowdoc_string)+ @injection.content)
  end_tag: (heredoc_end) @injection.language)

((function_call_expression
  function: (name) @_function
  arguments: (arguments
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#match? @_function "^preg_")
  (#set! injection.language "regex"))

((function_call_expression
  function: (name) @_function
  arguments: (arguments
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#any-of? @_function "exec" "passthru" "popen" "proc_open" "shell_exec" "system")
  (#set! injection.language "bash"))

((shell_command_expression
  (string_content) @injection.content)
  (#set! injection.language "bash"))

((function_call_expression
  function: (name) @_function
  arguments: (arguments
    (_)
    (argument
      (_
        (string_content) @injection.content))))
  (#match? @_function "^mysqli_")
  (#set! injection.language "sql"))

((member_call_expression
  name: (name) @_function
  arguments: (arguments
    .
    (argument
      (_
        (string_content) @injection.content))))
  (#any-of? @_function "prepare" "query")
  (#set! injection.language "sql"))
