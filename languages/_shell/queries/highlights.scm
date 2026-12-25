; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
  "[["
  "]]"
  "(("
  "))"
] @punctuation.bracket

[
  ";"
  ";;"
  ";&"
  ";;&"
  "&"
] @punctuation.delimiter

[
  ">"
  ">>"
  "<"
  "<<"
  "&&"
  "|"
  "|&"
  "||"
  "="
  "+="
  "=~"
  "=="
  "!="
  "&>"
  "&>>"
  "<&"
  ">&"
  ">|"
  "<<-"
  "<<<"
  "<>"
  "!"
] @operator

[
  (string)
  (raw_string)
  (ansi_c_string)
  (heredoc_body)
] @string

(escape_sequence) @constant.character.escape

[
  (heredoc_start)
  (heredoc_end)
] @label

(variable_assignment
  (word) @string)

(for_statement
  value: (word) @string)

((word) @string
  (#has-parent? @string "unary_expression" "binary_expression" "test_command"))

(expansion
  (word) @string)

(array
  (word) @string)

(array_entry
  (word) @string)

(array_entry
  key: (word) @variable.other.member)

(case_item
  value: (word) @string)

(concatenation
  (word) @string)

[
  "if"
  "then"
  "else"
  "elif"
  "fi"
  "case"
  "in"
  "esac"
] @keyword.control.conditional

[
  "for"
  "do"
  "done"
  "select"
  "until"
  "while"
] @keyword.control.repeat

(for_statement
  "in" @keyword.control.repeat)

[
  "declare"
  "local"
  "typeset"
] @keyword.storage.type

[
  "export"
  "readonly"
] @keyword.storage.modifier

[
  "unset"
  "unsetenv"
] @keyword

[
  "@test"
  "function"
] @keyword.function

(special_variable_name) @variable.builtin

; trap -l
((word) @constant.builtin
  (#any-of? @constant.builtin
    "SIGHUP" "SIGINT" "SIGQUIT" "SIGILL" "SIGTRAP" "SIGABRT" "SIGBUS" "SIGFPE" "SIGKILL" "SIGUSR1"
    "SIGSEGV" "SIGUSR2" "SIGPIPE" "SIGALRM" "SIGTERM" "SIGSTKFLT" "SIGCHLD" "SIGCONT" "SIGSTOP"
    "SIGTSTP" "SIGTTIN" "SIGTTOU" "SIGURG" "SIGXCPU" "SIGXFSZ" "SIGVTALRM" "SIGPROF" "SIGWINCH"
    "SIGIO" "SIGPWR" "SIGSYS" "SIGRTMIN" "SIGRTMIN+1" "SIGRTMIN+2" "SIGRTMIN+3" "SIGRTMIN+4"
    "SIGRTMIN+5" "SIGRTMIN+6" "SIGRTMIN+7" "SIGRTMIN+8" "SIGRTMIN+9" "SIGRTMIN+10" "SIGRTMIN+11"
    "SIGRTMIN+12" "SIGRTMIN+13" "SIGRTMIN+14" "SIGRTMIN+15" "SIGRTMAX-14" "SIGRTMAX-13"
    "SIGRTMAX-12" "SIGRTMAX-11" "SIGRTMAX-10" "SIGRTMAX-9" "SIGRTMAX-8" "SIGRTMAX-7" "SIGRTMAX-6"
    "SIGRTMAX-5" "SIGRTMAX-4" "SIGRTMAX-3" "SIGRTMAX-2" "SIGRTMAX-1" "SIGRTMAX"))

((word) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "true" "false"))

(comment) @comment.line

((program
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

(test_operator) @operator

(command_substitution
  [
    "$("
    "`"
    ")"
  ] @punctuation.special)

(process_substitution
  [
    "<("
    ">("
  ] @punctuation.special
  ")" @punctuation.special)

(arithmetic_expansion
  [
    "$(("
    "$["
    "))"
    "]"
  ] @punctuation.special)

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

(binary_expression
  operator: _ @operator)

(unary_expression
  operator: _ @operator)

(postfix_expression
  operator: _ @operator)

(function_definition
  name: (word) @function)

(command_name
  (word) @function)

"time" @function.builtin

((command_name
  (word) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "break" "continue"))

((command_name
  (word) @keyword.control.return)
  (#any-of? @keyword.control.return "exit" "return"))

(command
  argument: [
    (word) @variable.parameter
    (concatenation
      (word) @variable.parameter)
  ])

(declaration_command
  (word) @variable.parameter)

(unset_command
  (word) @variable.parameter)

(number) @constant.numeric.integer

((word) @constant.numeric.integer
  (#match? @constant.numeric.integer "^-?[0-9]+$"))

(file_redirect
  (word) @string.special.path)

(herestring_redirect
  (word) @string)

(file_descriptor) @operator

(simple_expansion
  "$" @punctuation.special) @none

(expansion
  "${" @punctuation.special
  "}" @punctuation.special) @none

(expansion
  operator: _ @punctuation.special)

(subscript
  index: (word) @string)

((subscript
  index: (word) @constant.character)
  (#any-of? @constant.character "@" "*"))

(variable_name) @variable

((variable_name) @constant
  (#match? @constant "^[A-Z][A-Z_0-9]*$"))

[
  (extglob_pattern)
  (pattern)
  (regex)
] @string.regexp

(extglob_pattern
  (word) @string.regexp)

(extglob_pattern
  [
    "("
    ")"
    "|"
  ] @string.regexp)

(brace_expression) @constant.numeric.integer

(for_statement
  value: (concatenation) @string)
