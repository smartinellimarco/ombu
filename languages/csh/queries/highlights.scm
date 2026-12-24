[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ";"
  "&"
  ":"
] @punctuation.delimiter

[
  "="
  "+="
  "-="
  "*="
  "/="
  "%="
  "^="
  "&="
  "|="
  "++"
  "--"
  "&&"
  "||"
  "|"
  "|&"
  "<"
  ">"
  ">>"
  ">&"
  "<<"
] @operator

(binary_expression
  operator: _ @operator)

(unary_expression
  operator: _ @operator)

(expansion
  operator: _ @operator)

(test_operator) @operator

[
  "if"
  "then"
  "else"
  "endif"
  "switch"
  "case"
  "default:"
  "endsw"
] @keyword.control.conditional

[
  "while"
  "foreach"
  "end"
] @keyword.control.repeat

"exit" @keyword.control.return

[
  "goto"
  "onintr"
] @keyword.control

[
  "set"
  "setenv"
  "alias"
  "@"
] @keyword

(comment) @comment.line

((source_file
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

(help) @comment.block.documentation

[
  (string)
  (raw_string)
  (heredoc_body)
] @string

(escape_sequence) @constant.character.escape

[
  (heredoc_start)
  (heredoc_end)
  (label_name)
] @label

(goto_command
  label: (word) @label)

(array
  (word) @string)

(assignment
  value: (word) @string)

(setenv_command
  value: (word) @string)

(case_item
  pattern: (word) @string)

(concatenation
  (word) @string)

(binary_expression
  (word) @string)

(test_expression
  (word) @string)

(file_redirect
  target: (word) @string.special.path)

(command_name
  (word) @function)

((command_name
  (word) @function.builtin)
  (#any-of? @function.builtin
    ":" "alloc" "bg" "bindkey" "builtins" "bye" "cd" "chdir" "complete" "dirs" "echo" "echotc" "eval" "exec"
    "fg" "filetest" "glob" "hashstat" "history" "hup" "jobs" "kill" "limit" "log" "login" "logout" "ls-F"
    "newgrp" "nice" "nohup" "notify" "popd" "printenv" "pushd" "rehash" "repeat" "sched" "setpath" "settc"
    "setty" "shift" "source" "stop" "suspend" "telltc" "termname" "time" "umask" "unalias" "uncomplete"
    "unhash" "unlimit" "unset" "unsetenv" "wait" "where" "which"))

((command_name
  (word) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "breaksw"))

((command_name
  (word) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "break" "continue"))

(command
  argument: [
    (word) @variable.parameter
    (concatenation
      (word) @variable.parameter)
  ])

(alias_command
  .
  argument: (word) @function)

(flag) @variable.parameter

(variable_name) @variable

((variable_name) @constant
  (#match? @constant "^[A-Z][A-Z_0-9]*$"))

((variable_name) @variable.builtin
  (#any-of? @variable.builtin
    "argv" "cdpath" "cwd" "dirstack" "echo_style" "gid" "history" "home" "owd" "path" "prompt" "shell"
    "shlvl" "status" "tcsh" "term" "tty" "uid" "user" "version" "HOME" "PATH" "PWD" "SHELL" "TERM" "USER"))

(special_variable_name) @variable.builtin

(modifier) @function.method

((word) @constant.numeric.integer
  (#match? @constant.numeric.integer "^-?[0-9]+$"))

(expansion
  [
    "$"
    "${"
    "}"
  ] @punctuation.special)

(command_substitution
  "`" @punctuation.special)
