; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(val_string) @string

; Commands
(cmd_identifier) @function

((command
  head: (cmd_identifier) @function.builtin)
  (#any-of? @function.builtin "all"
    "ansi" "any" "append" "ast" "bits" "bytes" "cal" "cd" "char" "chunk-by" "chunks" "clear" "collect"
    "columns" "compact" "complete" "config" "cp" "date" "debug" "decode" "default" "detect" "drop" "du"
    "each" "encode" "enumerate" "every" "exec" "exit" "explain" "explore" "fill" "filter" "find" "first"
    "flatten" "format" "from" "generate" "get" "glob" "grid" "group-by" "hash" "headers" "histogram"
    "history" "http" "input" "insert" "inspect" "interleave" "into" "is-empty" "is-not-empty" "is-terminal"
    "items" "job" "join" "keybindings" "kill" "last" "length" "let-env" "lines" "load-env" "ls" "math"
    "merge" "metadata" "mkdir" "mktemp" "move" "mv" "nu-check" "nu-highlight" "open" "panic" "par-each"
    "parse" "path" "plugin" "port" "prepend" "print" "ps" "query" "random" "reduce" "reject" "rename"
    "reverse" "rm" "roll" "rotate" "run-external" "save" "schema" "select" "seq" "shuffle" "skip" "sleep"
    "slice" "sort" "sort-by" "split" "start" "stor" "str" "sys" "table" "take" "tee" "term" "timeit" "to"
    "touch" "transpose" "tutor" "ulimit" "uname" "uniq" "uniq-by" "update" "upsert" "url" "values"
    "version" "view" "watch" "which" "whoami" "window" "with-env" "wrap" "zip"))

(command
  "^" @operator)

(command
  head: (val_string) @function)

"where" @function.builtin

((command
  head: (cmd_identifier) @keyword)
  (#any-of? @keyword "do" "hide" "hide-env" "overlay"))

((command
  head: (cmd_identifier) @keyword.control.import)
  (#any-of? @keyword.control.import "source" "source-env"))

((command
  head: (cmd_identifier) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "break" "continue"))

((command
  head: (cmd_identifier) @keyword.control.return)
  (#eq? @keyword.control.return "return"))

((command
  head: (cmd_identifier) @keyword.control.exception
  arg_str: (val_string) @_make)
  (#eq? @keyword.control.exception "error")
  (#eq? @_make "make"))

; Definitions
(decl_def
  quoted_name: (val_string) @function)

(decl_def
  unquoted_name: (cmd_identifier) @function)

(decl_alias
  unquoted_name: (cmd_identifier) @function)

(decl_module
  unquoted_name: (cmd_identifier) @namespace)

(decl_use
  module: (unquoted) @namespace)

(scope_pattern
  (wild_card) @operator)

; Parameters and flags
(parameter
  param_name: (identifier) @variable.parameter)

(param_opt
  name: (identifier) @variable.parameter)

(param_rest
  name: (identifier) @variable.parameter)

(param_long_flag
  "--" @variable.parameter)

(param_short_flag
  "-" @variable.parameter)

[
  (long_flag_identifier)
  (param_short_flag_identifier)
  (short_flag_identifier)
] @variable.parameter

(long_flag
  "--" @variable.parameter)

(short_flag
  "-" @variable.parameter)

(param_completer
  (cmd_identifier) @function)

; Variables: $in, $env and $nu are Nu's own
(val_variable
  "$" @variable)

(val_cellpath
  "$" @variable)

(param_completer
  "@" @operator)

(val_variable
  [
    "env"
    "in"
    "nu"
  ] @variable.builtin)

(path) @variable.other.member

(record_entry
  key: (identifier) @variable.other.member)

(record_entry
  key: (val_string) @variable.other.member)

(collection_type
  key: (identifier) @variable.other.member)

(stmt_const
  (identifier) @constant)

; Types
(flat_type) @type.builtin

(list_type
  "list" @type.builtin)

(collection_type
  [
    "record"
    "table"
  ] @type.builtin)

(composite_type
  "oneof" @type.builtin)

; Literals
(val_interpolated
  [
    "$\""
    "$'"
    "\""
    "'"
  ] @string)

[
  (escaped_interpolated_content)
  (unescaped_interpolated_content)
] @string

[
  (raw_string_begin)
  (raw_string_end)
] @punctuation.special

[
  (escape_sequence)
  (inter_escape_sequence)
] @constant.character.escape

[
  (val_binary)
  (val_date)
  (val_number)
] @constant.numeric

[
  (duration_unit)
  (filesize_unit)
] @constant.numeric

(val_bool) @constant.builtin.boolean

(val_nothing) @constant.builtin

"_" @variable.builtin

(comment) @comment.line

((comment)+ @comment.line.documentation
  .
  (decl_def))

(parameter
  (comment) @comment.line.documentation)

(shebang) @keyword.directive

(attribute
  "@" @attribute)

(attribute_identifier) @attribute

; What is matched against a regex
(_
  opr: [
    "!~"
    "=~"
    "like"
    "not-like"
  ]
  rhs: (_
    (string_content) @string.regexp))

; Keywords

[
  "let"
  "mut"
] @keyword

[
  "def"
  "extern"
] @keyword.function

[
  "alias"
  "const"
  "module"
] @keyword.storage.type

[
  "export"
  "export-env"
] @keyword.storage.modifier

"use" @keyword.control.import

[
  "else"
  "if"
  "match"
] @keyword.control.conditional

[
  "for"
  "loop"
  "while"
] @keyword.control.repeat

(ctrl_for
  "in" @keyword.control.repeat)

[
  "catch"
  "finally"
  "try"
] @keyword.control.exception

(expr_binary
  opr: _ @operator)

(where_predicate
  opr: _ @operator)

(assignment
  opr: _ @operator)

[
  "and"
  "bit-and"
  "bit-or"
  "bit-shl"
  "bit-shr"
  "bit-xor"
  "ends-with"
  "has"
  "like"
  "mod"
  "not"
  "not-has"
  "not-in"
  "not-like"
  "or"
  "starts-with"
  "xor"
] @keyword.operator

(expr_binary
  "in" @keyword.operator)

(where_predicate
  "in" @keyword.operator)

; Signs
[
  "->"
  ".."
  "..<"
  "..="
  "="
  "=>"
  "e+o>"
  "e+o>>"
  "e+o>|"
  "e>"
  "e>>"
  "e>|"
  "err+out>"
  "err+out>>"
  "err+out>|"
  "err>"
  "err>>"
  "err>|"
  "o+e>"
  "o+e>>"
  "o+e>|"
  "o>"
  "o>>"
  "out+err>"
  "out+err>>"
  "out+err>|"
  "out>"
  "out>>"
  "|"
] @operator

(expr_unary
  "-" @operator)

(param_rest
  "..." @operator)

(param_opt
  "?" @operator)

[
  ","
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "...("
  "...["
  "...{"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(list_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(collection_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(composite_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(parameter_pipes
  "|" @punctuation.bracket)

(expr_interpolated
  [
    "("
    ")"
  ] @punctuation.special)

