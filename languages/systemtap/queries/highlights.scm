; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

(shebang_line) @keyword.directive

; Names

(identifier) @variable

; What the probe sees: $fd, $$parms
((identifier) @variable.builtin
  (#match? @variable.builtin "^\\$"))

[
  (script_argument_number)
  (script_argument_string)
] @variable.builtin

(member_expression
  member: (identifier) @variable.other.member)

(parameter
  name: (identifier) @variable.parameter)

(preprocessor_macro_definition
  parameter: (identifier) @variable.parameter)

(preprocessor_constant) @constant.builtin

(type) @type.builtin

; Functions and probes

(function_definition
  name: (identifier) @function)

(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "abort" "addr" "assert" "backtrace" "caller" "cmdline_str" "cpu" "cpuid" "ctime" "egid" "error" "errno_str" "euid"
    "execname" "exit" "ftrace" "get_cycles" "gettimeofday_ms" "gettimeofday_ns" "gettimeofday_s" "gettimeofday_us" "gid"
    "isinstr" "isdigit" "kernel_int" "kernel_long" "kernel_string" "local_clock_ns" "local_clock_us" "log" "module_name"
    "pexecname" "pid" "pn" "pp" "ppid" "ppfunc" "print" "print_backtrace" "print_regs" "print_stack" "print_ubacktrace"
    "printd" "printdln" "printf" "println" "probefunc" "probemod" "pstrace" "randint" "register" "returnstr" "returnval"
    "sprint" "sprint_backtrace" "sprintd" "sprintdln" "sprintf" "sprintln" "str_replace" "stringat" "strlen" "strpos"
    "strtol" "substr" "symdata" "symname" "system" "target" "task_current" "task_execname" "task_pid" "text_str" "thread_indent"
    "tid" "tokenize" "tz_ctime" "uid" "umodname" "user_int" "user_long" "user_string" "user_string_n" "usymdata" "usymname"
    "warn")
  (#is-not? local))

(probe_point_component) @function

(preprocessor_macro_definition
  name: (identifier) @function.macro)

(preprocessor_macro_expansion) @function.macro

((preprocessor_macro_expansion) @function.builtin
  (#match? @function.builtin
    "^@(avg|cast|cast_module_sdt|choose_defined|const|count|defined|entry|hist_linear|hist_log|kderef|kregister|max|min|perf|probewrite|sum|uderef|uregister|var|variance)\\b"))

(aggregation_operator) @function.builtin

; Literals

(number) @constant.numeric.integer

(string) @string

(escape_sequence) @constant.character.escape

; Keywords

[
  "function"
  "probe"
] @keyword.function

"global" @keyword.storage.type

"private" @keyword.storage.modifier

"limit" @keyword

[
  "delete"
  "in"
] @keyword.operator

[
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "foreach"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(foreach_statement
  "in" @keyword.control.repeat)

[
  "return"
  (next_statement)
] @keyword.control.return

[
  "catch"
  "try"
] @keyword.control.exception

[
  "%("
  "%)"
  "%:"
  "%?"
  "%{"
  "%}"
  "@define"
] @keyword.directive

; Signs

[
  "!"
  "!="
  "!~"
  "$"
  "$$"
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  ".="
  "/"
  "/="
  "<"
  "<<"
  "<<<"
  "<<="
  "<="
  "="
  "=="
  "=~"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
  (wrap)
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(binary_expression
  "." @operator)

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
