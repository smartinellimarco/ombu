; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array)
  (arraylen)
  (glob)
  (hash)
  (scalar)
] @variable

[
  (container_variable)
  (keyval_container_variable)
  (slice_container_variable)
] @variable

; $_, @ARGV, %ENV
((varname) @variable.builtin
  (#any-of? @variable.builtin "ARGV" "ARGVOUT" "ENV" "INC" "SIG" "_" "a" "b" "self"))

((varname) @variable.builtin
  (#match? @variable.builtin "^(\\^\\w+|[^a-zA-Z_{]+)$"))

((filehandle) @variable.builtin
  (#any-of? @variable.builtin "STDERR" "STDIN" "STDOUT"))

; Packages
(package) @namespace

(class_statement
  name: (package) @type)

(role_statement
  name: (package) @type)

(method_call_expression
  invocant: (bareword) @type)

(require_expression
  (bareword) @namespace)

(relational_expression
  operator: "isa"
  right: (bareword) @type)

; Members and parameters
(hash_element_expression
  key: [
    (autoquoted_bareword)
    (string_literal)
  ] @variable.other.member)

(anonymous_hash_expression
  (list_expression
    (autoquoted_bareword) @variable.other.member
    .
    "=>"))

(list_expression
  (autoquoted_bareword) @variable.other.member
  .
  "=>")

(signature
  (_
    (scalar) @variable.parameter))

(signature
  (_
    (array) @variable.parameter))

(signature
  (_
    (hash) @variable.parameter))

; Functions
(function) @function

; \&name
(function
  (varname) @function)

((function) @function.builtin
  (#any-of? @function.builtin "accept"
    "atan2" "bind" "binmode" "bless" "chmod" "chown" "connect" "crypt" "dbmopen" "exec" "fcntl" "flock"
    "formline" "gethostbyaddr" "getnetbyaddr" "getpriority" "getprotobynumber" "getservbyname"
    "getservbyport" "getsockopt" "glob" "index" "ioctl" "join" "kill" "link" "listen" "mkdir" "msgctl"
    "msgget" "msgrcv" "msgsend" "open" "opendir" "pack" "pipe" "print" "printf" "push" "read" "recv"
    "rename" "return" "reverse" "rindex" "say" "seek" "seekdir" "select" "semctl" "semget" "semop" "send"
    "setpgrp" "setpriority" "setsockopt" "shmctl" "shmread" "shmwrite" "shutdown" "socket" "socketpair"
    "splice" "split" "sprintf" "substr" "symlink" "syscall" "sysopen" "sysread" "sysseek" "system"
    "syswrite" "tie" "truncate" "unlink" "unpack" "unshift" "utime" "vec" "waitpid" "warn" "print" "printf"
    "say" "push" "unshift" "splice" "join" "open"))

(subroutine_declaration_statement
  name: (bareword) @function)

(method_declaration_statement
  name: (bareword) @function.method)

(method) @function.method

(func0op_call_expression
  function: _ @function.builtin)

(func1op_call_expression
  function: _ @function.builtin)

[
  "grep"
  "map"
  "sort"
] @function.builtin

((function) @keyword.control.exception
  (#any-of? @keyword.control.exception "carp" "confess" "croak" "die" "warn"))

(attribute_name) @attribute

(label) @label

(statement_label
  label: _ @label)

; Literals
[
  (command_string)
  (heredoc_content)
  (interpolated_string_literal)
  (quoted_word_list)
  (replacement)
  (string_literal)
  (transliteration_content)
] @string

(fileglob_expression
  (string_content) @string)

(format_statement
  "format" @keyword.storage.type
  (bareword) @function
  "=" @operator
  (format_content) @string)

[
  (command_heredoc_token)
  (heredoc_end)
  (heredoc_token)
] @label

[
  (match_regexp)
  (quoted_regexp)
  (regexp_content)
] @string.regexp

[
  (match_regexp_modifiers)
  (quoted_regexp_modifiers)
  (substitution_regexp_modifiers)
  (transliteration_modifiers)
] @string.special

[
  (escape_sequence)
  (escaped_delimiter)
] @constant.character.escape

[
  (number)
  (version)
] @constant.numeric

(boolean) @constant.builtin.boolean

"undef" @constant.builtin

[
  (comment)
  (data_section)
] @comment.line

(pod) @comment.block.documentation

((source_file
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

(eof_marker) @keyword.directive

(prototype) @variable.parameter

; Keywords
[
  "defer"
  "do"
  "eval"
] @keyword

[
  "extended"
  "method"
  "sub"
] @keyword.function

[
  "class"
  "package"
  "role"
] @keyword.storage.type

[
  "async"
  "dynamically"
  "field"
  "local"
  "my"
  "our"
  "state"
] @keyword.storage.modifier

(phaser_statement
  phase: _ @keyword)

(class_phaser_statement
  phase: _ @keyword)

[
  "and"
  "cmp"
  "eq"
  "eqr"
  "equ"
  "ge"
  "gt"
  "isa"
  "le"
  "lt"
  "ne"
  "or"
  "xor"
] @keyword.operator

[
  "await"
  "goto"
] @keyword.control

[
  "else"
  "elsif"
  "if"
  "unless"
] @keyword.control.conditional

[
  "break"
  "continue"
  "for"
  "foreach"
  "last"
  "next"
  "redo"
  "until"
  "while"
] @keyword.control.repeat

"return" @keyword.control.return

[
  "catch"
  "finally"
  "try"
  (yadayada)
] @keyword.control.exception

[
  "no"
  "require"
  "use"
] @keyword.control.import

; Signs
(_
  operator: _ @operator)

(conditional_expression
  [
    "?"
    ":"
  ] @operator)

[
  "\\"
  "=>"
] @operator

; $a->@*
(array_deref_expression
  [
    "*"
    "@"
  ] @operator)

(arraylen_deref_expression
  [
    "$#"
    "*"
  ] @operator)

(hash_deref_expression
  [
    "%"
    "*"
  ] @operator)

(scalar_deref_expression
  [
    "$"
    "*"
  ] @operator)

(amper_deref_expression
  [
    "&"
    "*"
  ] @operator)

(glob_deref_expression
  "*" @operator)

(logical_not_expression
  "not" @keyword.operator)

(lowprec_logical_expression
  operator: _ @keyword.operator)

(equality_expression
  operator: [
    "cmp"
    "eq"
    "eqr"
    "equ"
    "ne"
  ] @keyword.operator)

(relational_expression
  operator: [
    "ge"
    "gt"
    "isa"
    "le"
    "lt"
  ] @keyword.operator)

(match_regexp
  operator: _ @string.regexp)

(substitution_regexp
  operator: _ @string.regexp)

[
  ","
  "->"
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

; "${name}"

(scalar
  [
    "{"
    "}"
  ] @punctuation.special)

(array
  [
    "{"
    "}"
  ] @punctuation.special)

(hash
  [
    "{"
    "}"
  ] @punctuation.special)

(glob
  [
    "{"
    "}"
  ] @punctuation.special)

(arraylen
  [
    "{"
    "}"
  ] @punctuation.special)

(container_variable
  [
    "{"
    "}"
  ] @punctuation.special)

(slice_container_variable
  [
    "{"
    "}"
  ] @punctuation.special)

(keyval_container_variable
  [
    "{"
    "}"
  ] @punctuation.special)
