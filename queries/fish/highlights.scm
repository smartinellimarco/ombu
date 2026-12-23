; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Commands
(command
  name: (word) @function)

((command
  name: (word) @function.builtin)
  (#any-of? @function.builtin "."
    ":" "_" "abbr" "alias" "argparse" "bg" "bind" "block" "breakpoint" "builtin" "cd" "command"
    "commandline" "complete" "contains" "count" "disown" "echo" "emit" "eval" "exec" "exit" "fg"
    "fish_indent" "fish_key_reader" "functions" "history" "isatty" "jobs" "math" "path" "printf" "pwd"
    "random" "read" "realpath" "set" "set_color" "source" "status" "string" "test" "time" "type" "ulimit"
    "wait"))

((command
  name: (word) @keyword.control.import)
  (#eq? @keyword.control.import "source"))

(function_definition
  name: [
    (concatenation)
    (word)
  ] @function)

((command
  argument: (word) @variable.parameter)
  (#match? @variable.parameter "^-"))

((function_definition
  option: [
    (concatenation)
    (word)
  ] @variable.parameter)
  (#match? @variable.parameter "^-"))

; test and [ ... ]
((command
  name: (word) @_test
  argument: (word) @operator)
  (#any-of? @_test "[" "test")
  (#match? @operator "^(!?=|-[a-zA-Z]+)$"))

((command
  name: (word) @punctuation.bracket)
  (#eq? @punctuation.bracket "["))

((command
  name: (word) @_test
  argument: (word) @punctuation.bracket
  .)
  (#eq? @_test "[")
  (#eq? @punctuation.bracket "]"))

; Variables
(variable_name) @variable

((variable_name) @variable.builtin
  (#any-of? @variable.builtin "BROWSER"
    "CDPATH" "CMD_DURATION" "COLUMNS" "EUID" "FISH_DEBUG" "FISH_DEBUG_OUTPUT" "FISH_VERSION" "HOME" "IFS"
    "LANG" "LANGUAGE" "LC_ALL" "LC_COLLATE" "LC_CTYPE" "LC_MESSAGES" "LC_MONETARY" "LC_NUMERIC" "LC_TIME"
    "LINES" "PATH" "PWD" "SHLVL" "TERM" "USER" "_" "argv" "fish_ambiguous_width"
    "fish_autosuggestion_enabled" "fish_color_autosuggestion" "fish_color_cancel" "fish_color_command"
    "fish_color_comment" "fish_color_cwd" "fish_color_cwd_root" "fish_color_end" "fish_color_error"
    "fish_color_escape" "fish_color_history_current" "fish_color_host" "fish_color_host_remote"
    "fish_color_keyword" "fish_color_normal" "fish_color_operator" "fish_color_option" "fish_color_param"
    "fish_color_redirection" "fish_color_search_match" "fish_color_selection" "fish_color_status"
    "fish_color_user" "fish_color_valid_path" "fish_complete_path" "fish_cursor_default"
    "fish_cursor_external" "fish_cursor_insert" "fish_cursor_replace" "fish_cursor_replace_one"
    "fish_cursor_selection_mode" "fish_cursor_visual" "fish_emoji_width" "fish_escape_delay_ms"
    "fish_function_path" "fish_greeting" "fish_handle_reflow" "fish_history" "fish_key_bindings"
    "fish_kill_signal" "fish_killring" "fish_pager_color_background" "fish_pager_color_completion"
    "fish_pager_color_description" "fish_pager_color_prefix" "fish_pager_color_progress"
    "fish_pager_color_secondary_background" "fish_pager_color_secondary_completion"
    "fish_pager_color_secondary_description" "fish_pager_color_secondary_prefix"
    "fish_pager_color_selected_background" "fish_pager_color_selected_completion"
    "fish_pager_color_selected_description" "fish_pager_color_selected_prefix" "fish_pid" "fish_read_limit"
    "fish_sequence_key_delay_ms" "fish_term24bit" "fish_term256" "fish_terminal_color_theme" "fish_trace"
    "fish_user_paths" "history" "hostname" "last_pid" "pipestatus" "status" "status_generation" "umask"
    "version" "argv" "history" "pipestatus" "status"))

(variable_expansion
  "$" @variable)

; Literals
[
  (double_quote_string)
  (single_quote_string)
] @string

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (glob)
  (home_dir_expansion)
] @string.special.path

(file_redirect
  destination: (word) @string.special.path)

((word) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

(comment) @comment.line

((program
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

; Keywords
(function_definition
  [
    "end"
    "function"
  ] @keyword.function)

(if_statement
  [
    "end"
    "if"
  ] @keyword.control.conditional)

(switch_statement
  [
    "end"
    "switch"
  ] @keyword.control.conditional)

(else_if_clause
  [
    "else"
    "if"
  ] @keyword.control.conditional)

(case_clause
  "case" @keyword.control.conditional)

(else_clause
  "else" @keyword.control.conditional)

(while_statement
  [
    "end"
    "while"
  ] @keyword.control.repeat)

(for_statement
  [
    "end"
    "for"
    "in"
  ] @keyword.control.repeat)

(begin_statement
  [
    "begin"
    "end"
  ] @keyword)

[
  (break)
  (continue)
] @keyword.control.repeat

(return
  "return" @keyword.control.return)

[
  "and"
  "not"
  "or"
] @keyword.operator

; Signs
[
  "!"
  "&"
  "&&"
  "&|"
  ".."
  "2>|"
  "="
  "|"
  "||"
  (direction)
  (stream_redirect)
] @operator

[
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(command_substitution
  [
    "$"
    "("
    ")"
  ] @punctuation.special)
