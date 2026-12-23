; From nvim-treesitter (Apache-2.0).

(line_comment) @comment.line

(block_comment) @comment.block

(hashbang) @keyword.directive

; Names

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

[
  (map_identifier)
  (scratch_variable)
] @variable

[
  (args_keyword)
  (argn_identifier)
  (discard_identifier)
  (retval_identifier)
  (script_parameter)
] @variable.builtin

((identifier) @variable.builtin
  (#match? @variable.builtin
    "^(arg\\d+|cgroup|comm|cpid|cpu|ctx|curtask|elapsed|func|gid|jiffies|kstack|ncpus|nsecs|numaid|pcomm|pid|ppid|probe|rand|sarg\\d+|stack|tid|uid|usermode|username|ustack)$")
  (#is-not? local))

(field_expression
  field: (identifier) @variable.other.member)

(offsetof_expression
  [
    ","
    "."
  ]
  (identifier) @variable.other.member)

(record
  .
  (identifier) @variable.other.member)

(config_assignment
  name: (identifier) @variable.other.member)

(config_assignment
  value: (identifier) @constant)

(named_argument
  name: (identifier) @variable.parameter)

(macro_parameters
  (_) @variable.parameter)

(macro_parameters
  (map_variable
    (map_identifier) @variable.parameter))

; Probes

(probe
  provider: (_) @type.builtin)

(bpf_identifier) @namespace

(probe
  module: (wildcard_identifier) @namespace)

(probe
  subsys: (wildcard_identifier) @namespace)

(probe
  namespace: (wildcard_identifier) @namespace)

(probe
  language: (wildcard_identifier) @type.builtin)

(probe
  function: [
    (identifier)
    (wildcard_identifier)
  ] @function)

(probe
  program_name: (wildcard_identifier) @function)

(probe
  event: [
    (identifier_with_dash)
    (wildcard_identifier)
  ] @function)

(probe
  object: (identifier) @function)

(probe
  signal: (identifier) @function)

(probe
  "signal" @type.builtin)

(file_identifier) @string.special.path

[
  "hz"
  (time_unit)
  (watchpoint_mode)
] @constant.builtin

; Types

(type_specifier
  (identifier) @type)

(pointer_type
  (identifier) @type)

(struct_type
  (identifier) @type)

(union_type
  (identifier) @type)

(enum_type
  (identifier) @type)

[
  "buffer"
  "inet"
  (integer_type)
  (string_type)
] @type.builtin

; Functions

(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "assert" "assert_str" "avg" "bswap" "buf" "cat" "cgroup_path" "cgroupid" "clear" "count" "debugf" "default" "delete"
    "errorf" "exit" "fail" "find" "has_key" "hash" "hist" "is_array" "is_integer" "is_literal" "is_ptr" "is_str"
    "is_unsigned_integer" "join" "kaddr" "kptr" "kstack" "ksym" "len" "lhist" "llist" "lruhash" "macaddr" "max" "memcmp" "min"
    "nsecs" "ntop" "offsetof" "override" "path" "percpu_kaddr" "percpuarray" "percpuhash" "percpulruhash" "pid" "ppid" "print" "printf"
    "pton" "reg" "signal" "sizeof" "skboutput" "socket_cookie" "stats" "str" "strcontains" "strerror" "strftime" "strncmp" "sum"
    "syscall_name" "system" "tid" "time" "tseries" "uaddr" "uptr" "ustack" "usym" "unwatch" "warnf" "zero")
  (#is-not? local))

(call_expression
  namespace: _ @namespace)

(macro_definition
  name: (identifier) @function.macro)

; Literals

(string_literal) @string

(probe
  binary: (string_literal) @string.special.path)

(escape_sequence) @constant.character.escape

[
  (decimal_number)
  (integer_literal)
] @constant.numeric.integer

; 10ms
((integer_literal) @constant.numeric
  (#match? @constant.numeric "^[0-9_]+(ns|us|ms|s|m|h|d)$"))

(field_expression
  field: (integer_literal) @variable.other.member)

(boolean_literal) @constant.builtin.boolean

; Keywords

[
  "enum"
  "let"
  "struct"
  "union"
] @keyword.storage.type

"macro" @keyword.function

[
  "comptime"
  "config"
] @keyword

[
  "__attribute"
  "__attribute__"
] @attribute

"import" @keyword.control.import

[
  "offsetof"
  "sizeof"
  "typeof"
] @keyword.operator

[
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "unroll"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

"return" @keyword.control.return

; Signs

[
  "!"
  "!="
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
  ".."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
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
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
  "@"
] @punctuation.delimiter

(conditional_expression
  ":" @operator)

(predicate
  "/" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
