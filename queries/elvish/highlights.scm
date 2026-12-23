; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (bareword)
  (string)
] @string

((bareword) @variable.parameter
  (#match? @variable.parameter "^--?[a-zA-Z]"))

[
  (io_port)
  (number)
] @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(wildcard) @string.special

(file) @string.special.path

; Variables
[
  (lhs
    (identifier) @variable)
  (variable_deletion
    (identifier) @variable)
  (for
    var: (identifier) @variable)
  (catch
    exception: (identifier) @variable)
]

(variable
  "$" @punctuation.special
  (identifier) @variable)

((variable
  (identifier) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "false" "true"))

((variable
  (identifier) @constant.builtin)
  (#any-of? @constant.builtin "nil" "ok"))

((variable
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin "_"
    "after-chdir" "args" "before-chdir" "buildinfo" "notify-bg-job-success" "num-bg-jobs" "paths" "pid"
    "pwd" "value-out-indicator" "version"))

; $f~ is the function f
((variable
  (identifier) @function)
  (#match? @function "~$"))

(parameter_list
  (identifier) @variable.parameter)

(option
  .
  (identifier) @variable.parameter)

(pair
  key: (_) @variable.other.member)

; Commands
(command
  head: (identifier) @function)

((command
  head: (identifier) @function.builtin)
  (#any-of? @function.builtin "all"
    "assoc" "base" "bool" "cd" "compact" "compare" "conj" "constantly" "count" "defer" "deprecate"
    "dir-history" "dissoc" "each" "eawk" "echo" "eval" "exact-num" "exec" "exit" "external" "float64"
    "from-json" "from-lines" "from-terminated" "has-env" "has-external" "has-key" "has-value" "inexact-num"
    "is" "keep-if" "keys" "kind-of" "make-map" "nop" "not" "not-eq" "ns" "num" "one" "only-bytes"
    "only-values" "order" "peach" "pprint" "print" "printf" "put" "rand" "randint" "range" "read-bytes"
    "read-line" "read-upto" "repeat" "repr" "resolve" "run-parallel" "search-external" "set-env" "get-env"
    "unset-env" "show" "sleep" "slurp" "styled" "styled-segment" "take" "drop" "tilde-abbr" "time"
    "to-json" "to-lines" "to-string" "to-terminated" "use-mod" "wcswidth" "eq"))

((command
  head: (identifier) @keyword.operator)
  (#any-of? @keyword.operator "and" "coalesce" "or"))

((command
  head: (identifier) @keyword.control.return)
  (#eq? @keyword.control.return "return"))

((command
  head: (identifier) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "break" "continue"))

((command
  head: (identifier) @keyword.control.exception)
  (#eq? @keyword.control.exception "fail"))

(function_definition
  (identifier) @function)

; Keywords
"fn" @keyword.function

"var" @keyword.storage.type

[
  "del"
  "set"
  "tmp"
] @keyword

"use" @keyword.control.import

(import
  .
  (bareword) @namespace
  .
  (bareword)? @namespace)

((import
  .
  (bareword) @string.special.path)
  (#match? @string.special.path "/"))

[
  "elif"
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "while"
] @keyword.control.repeat

[
  (for
    (else
      "else" @keyword.control.repeat))
  (while
    (else
      "else" @keyword.control.repeat))
]

[
  "catch"
  "finally"
  "try"
] @keyword.control.exception

(try
  (else
    "else" @keyword.control.exception))

; Signs
[
  "!="
  "!=s"
  "%"
  "&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "<=s"
  "<>"
  "<s"
  "="
  "=="
  "==s"
  ">"
  ">="
  ">=s"
  ">>"
  ">s"
  "@"
  "|"
] @operator

";" @punctuation.delimiter

[
  "("
  ")"
  "?("
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(parameter_list
  "|" @punctuation.bracket)

(comment) @comment.line
