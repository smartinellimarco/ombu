(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "in" "out")
  (#is-not? local))

(let_statement
  name: (identifier) @variable)

(config_statement
  name: (identifier) @variable)

(default_statement
  name: (identifier) @variable.other.member)

(task_recipe
  name: (identifier) @function)

[
  "build"
  "task"
] @keyword.function

(build_statement
  "build" @keyword)

[
  "config"
  "copy"
  "default"
  "delete"
  "depfile"
  "from"
  "run"
  "shell"
  "spawn"
  "to"
  "touch"
  "write"
  (capture_statement)
] @keyword

(env_statement
  "env" @keyword)

(env_remove_statement
  "env-remove" @keyword)

"let" @keyword.storage.type

"include" @keyword.control.import

; What is done with a value
(call
  name: _ @function.builtin)

(message
  name: _ @function.builtin)

(operation) @function.builtin

(match
  name: _ @keyword.control.conditional)

[
  "="
  "=>"
  "|"
] @operator

; Literals
[
  (command)
  (pattern)
  (string)
] @string

(include_statement
  (string) @string.special.path)

(from_statement
  (string) @string.special.path)

(build_recipe
  name: (pattern) @string.special.path)

(escape_sequence) @constant.character.escape

(boolean) @constant.builtin.boolean

(number) @constant.numeric.integer

; %.(c|cpp)
(stem) @variable.builtin

(one_of
  [
    "("
    ")"
  ] @punctuation.special)

(one_of
  "|" @operator)

(option) @string

; "{a,*:.c=.o}"
[
  (interpolation)
  (path_interpolation)
] @none

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

(path_interpolation
  [
    "<"
    ">"
  ] @punctuation.special)

(interpolation
  ":" @punctuation.delimiter)

(path_interpolation
  ":" @punctuation.delimiter)

(capture) @variable.builtin

(join) @operator

(modifier) @function.builtin

[
  (extension)
  (text)
] @string

(regex) @string.regexp

(replacement
  [
    "/"
    "s/"
  ] @punctuation.special)

[
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(match_block
  [
    "{"
    "}"
  ] @punctuation.bracket)

(recipe
  [
    "{"
    "}"
  ] @punctuation.bracket)

(run_block
  [
    "{"
    "}"
  ] @punctuation.bracket)

(one_of
  [
    "("
    ")"
  ] @punctuation.special)

(comment) @comment.line
