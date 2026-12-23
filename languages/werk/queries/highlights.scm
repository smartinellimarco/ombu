; From Helix (MPL-2.0).

(identifier) @variable

; Tasks and rules
(taskBlock
  name: (identifier) @function)

[
  "build"
  "task"
] @keyword.function

(build
  "build" @keyword)

[
  "config"
  "default"
] @keyword

"let" @keyword.storage.type

"include" @keyword.control.import

; The steps of a recipe
[
  "copy"
  "delete"
  "depfile"
  "from"
  "run"
  "shell"
  "to"
  "write"
] @keyword

[
  (envRemove
    "env-remove" @keyword)
  (setEnv
    "env" @keyword)
]

[
  (info
    "info" @function.builtin)
  (warn
    "warn" @function.builtin)
  (error
    "error" @function.builtin)
]

; Expressions
(getEnv
  "env" @function.builtin)

[
  "glob"
  "read"
  "which"
] @function.builtin

[
  "assert-eq"
  "dedup"
  "discard"
  "filter"
  "filter-match"
  "first"
  "flatten"
  "join"
  "last"
  "len"
  "lines"
  "map"
  "split"
  "tail"
] @function.builtin

"match" @keyword.control.conditional

[
  "="
  "=>"
  "|"
] @operator

; Literals
(string) @string

(include
  (exp
    (string) @string.special.path))

(interpolation
  (exp
    (identifier) @variable))

(interpolation
  [
    "{"
    "}"
    "<"
    ">"
  ] @punctuation.special)

(interpolationJoin) @variable.parameter

(number) @constant.numeric

"," @punctuation.delimiter

[
  (list
    [
      "["
      "]"
    ] @punctuation.bracket)
  (match
    [
      "{"
      "}"
    ] @punctuation.bracket)
  (recipe
    [
      "{"
      "}"
    ] @punctuation.bracket)
  (runBlock
    [
      "{"
      "}"
    ] @punctuation.bracket)
]

(comment) @comment.line
