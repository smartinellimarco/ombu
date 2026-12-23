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
  (case_fallthrough)
  (case_test_next)
  "&"
  "&!"
  "&|"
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
  "<>"
  ">!"
  ">>|"
  ">>!"
  "&>|"
  "&>!"
  "&>>|"
  "&>>!"
  "<&-"
  ">&-"
  "<<-"
  "<<<"
  ".."
  "!"
] @operator

[
  (string)
  (raw_string)
  (ansi_c_string)
  (heredoc_body)
] @string

[
  (heredoc_start)
  (heredoc_end)
] @label

(variable_assignment
  (word) @string)

(for_statement
  value: (word) @string)

((word) @string
  (#has-parent? @string "unary_expression" "binary_expression")
  (#has-ancestor? @string "test_command"))

(expansion
  (word) @string)

(array
  (word) @string)

(case_item
  value: (word) @string)

(concatenation
  (word) @string)

[
  "if"
  "then"
  "else"
  "elif"
  "} else"
  "} elif"
  "fi"
  "case"
  "in"
  "esac"
] @keyword.control.conditional

[
  "for"
  "foreach"
  "end"
  "repeat"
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
  "float"
  "integer"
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

"function" @keyword.function

"always" @keyword.control.exception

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
    "(("
  ] @punctuation.special
  "))" @punctuation.special)

(arithmetic_expansion
  "," @punctuation.delimiter)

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

(command_name
  (word) @function.builtin
  (#any-of? @function.builtin
    "." ":" "alias" "autoload" "bg" "bindkey" "break" "builtin" "bye" "cd" "chdir" "command" "compadd"
    "compdef" "compinit" "compset" "continue" "dirs" "disable" "disown" "echo" "echotc" "echoti"
    "emulate" "enable" "eval" "exec" "exit" "false" "fc" "fg" "functions" "getln" "getopts" "hash"
    "history" "jobs" "kill" "let" "limit" "log" "logout" "noglob" "popd" "print" "printf" "promptinit"
    "pushd" "pushln" "pwd" "read" "rehash" "return" "sched" "set" "setopt" "shift" "source" "stat"
    "suspend" "test" "times" "trap" "true" "ttyctl" "type" "typeset" "ulimit" "umask" "unalias"
    "unfunction" "unhash" "unlimit" "unsetopt" "vared" "wait" "whence" "where" "which" "zcompile"
    "zformat" "zle" "zmodload" "zparseopts" "zpty" "zregexparse" "zsocket" "zstyle" "ztcp"))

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

(file_redirect
  (word) @string.special.path)

(herestring_redirect
  (word) @string)

(file_descriptor) @operator

(variable_ref
  "$" @punctuation.special) @none

(expansion
  "${" @punctuation.special
  "}" @punctuation.special) @none

(expansion_default
  [
    ":-"
    ":="
    ":+"
    ":?"
    "::="
  ] @punctuation.special)

(expansion_pattern
  pattern: "#" @punctuation.special)

[
  (expansion_flags)
  (expansion_modifier)
  (expansion_style)
] @attribute

[
  (array_at)
  (array_star)
] @constant.character

[
  (glob_pattern)
  (zsh_glob_modifier)
  (zsh_glob_qualifier)
] @string.regexp

"``" @punctuation.special

[
  (simple_variable_name)
  (variable_name)
] @variable

(([
  (simple_variable_name)
  (variable_name)
] @constant)
  (#match? @constant "^_*[A-Z][A-Z\\d_]+$"))

; https://zsh.sourceforge.io/Doc/Release/Parameters.html
(([
  (simple_variable_name)
  (variable_name)
] @variable.builtin)
  (#any-of? @variable.builtin
    "CDPATH" "HOME" "IFS" "MAIL" "MAILPATH" "OPTARG" "OPTIND" "PATH" "PS1" "PS2" "ARGC"
    "CPUTYPE" "DIRSTACK" "EGID" "EPOCHREALTIME" "EPOCHSECONDS" "ERRNO" "EUID" "FUNCFILETRACE"
    "FUNCNEST" "FUNCSOURCETRACE" "FUNCSTACK" "GID" "HISTCMD" "HOST" "LINENO" "LOGNAME"
    "MACHTYPE" "OLDPWD" "OSTYPE" "PIPESTATUS" "PPID" "PWD" "RANDOM" "SECONDS" "SHLVL"
    "TRY_BLOCK_ERROR" "TRY_BLOCK_INTERRUPT" "TTY" "TTYIDLE" "UID" "USERNAME" "VENDOR"
    "ZSH_ARGZERO" "ZSH_EVAL_CONTEXT" "ZSH_EXECUTION_STRING" "ZSH_NAME" "ZSH_PATCHLEVEL"
    "ZSH_SCRIPT" "ZSH_SUBSHELL" "ZSH_VERSION" "BUFFER" "BUFFERLINES" "CONTEXT" "CURSOR"
    "CUTBUFFER" "HISTNO" "ISEARCHMATCH_ACTIVE" "ISEARCHMATCH_END" "ISEARCHMATCH_START" "KEYMAP"
    "KEYS" "KEYS_QUEUED_COUNT" "LASTABORTEDSEARCH" "LASTSEARCH" "LASTWIDGET" "LBUFFER" "MARK"
    "MATCH" "MBEGIN" "MEND" "NUMERIC" "PENDING" "POSTDISPLAY" "PREBUFFER" "PREDISPLAY" "PREFIX"
    "QIPREFIX" "QISUFFIX" "RBUFFER" "REGION_ACTIVE" "REPLY" "SAVECURSOR" "SUFFIX"
    "UNDO_CHANGE_NO" "UNDO_LIMIT_NO" "WIDGET" "WIDGETFUNC" "WIDGETSTYLE" "YANK_ACTIVE"
    "YANK_END" "YANK_START" "WORDS_STYLE" "ZLE_RECURSIVE" "ZLE_STATE" "CURRENT" "IPREFIX"
    "ISUFFIX" "compstate" "ARGV0" "BAUD" "COLUMNS" "CORRECT_IGNORE" "CORRECT_IGNORE_FILE"
    "DIRSTACKSIZE" "EDITOR" "ENV" "FCEDIT" "FIGNORE" "FPATH" "HISTCHARS" "HISTFILE"
    "HISTORY_IGNORE" "HISTSIZE" "KEYBOARD_HACK" "KEYTIMEOUT" "LANG" "LC_ALL" "LC_COLLATE"
    "LC_CTYPE" "LC_MESSAGES" "LC_NUMERIC" "LC_TIME" "LINES" "LISTMAX" "LOGCHECK" "MAILCHECK"
    "MANPATH" "MODULE_PATH" "NULLCMD" "POSTEDIT" "PROMPT" "PROMPT2" "PROMPT3" "PROMPT4"
    "PROMPTCHARS" "PS3" "PS4" "PSVAR" "READNULLCMD" "RPROMPT" "RPROMPT2" "RPS1" "RPS2"
    "SAVEHIST" "SHELL" "SPROMPT" "STTY" "TERM" "TIMEFMT" "TMOUT" "TMPPREFIX" "VISUAL" "WATCH"
    "WATCHFMT" "WORDCHARS" "ZBEEP" "ZDOTDIR" "ZLE_LINE_ABORTED" "ZLE_REMOVE_SUFFIX_CHARS"
    "ZLE_RPROMPT_INDENT" "ZLE_SPACE_SUFFIX_CHARS" "argv" "cdpath" "dirstack" "fignore" "fpath"
    "funcfiletrace" "funcsourcetrace" "funcstack" "functrace" "histchars" "killring" "mailpath"
    "manpath" "match" "mbegin" "mend" "module_path" "options" "path" "pipestatus" "prompt"
    "psvar" "reply" "signals" "watch" "words" "zsh_eval_context"))

[
  (regex)
  (extglob_pattern)
] @string.regexp

((word) @variable
  (#has-parent? @variable
    "binary_expression" "parenthesized_expression" "postfix_expression" "ternary_expression"
    "unary_expression")
  (#has-ancestor? @variable
    "arithmetic_expansion" "c_style_for_statement" "compound_statement")
  (#not-has-ancestor? @variable "test_command"))

(parenthesized_expression
  "," @punctuation.delimiter)

(for_statement
  value: (concatenation) @string)
