(symbol) @string

(number) @constant.numeric

(string) @string

(escape_sequence) @constant.character.escape

(comment) @comment.line

[
  (block_comment)
  (sexp_comment)
] @comment.block

; (name value)
(list
  .
  (symbol) @variable.other.member)

((list
  .
  (symbol) @variable.other.member
  .
  (symbol) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "false" "true"))

; `:standard`
((symbol) @constant.builtin
  (#match? @constant.builtin "^:"))

; `%{deps}`, `%{lib:name:file}`
(variable
  (name) @variable.builtin)

(argument) @string

(variable
  [
    "%{"
    "}"
  ] @punctuation.special)

(variable
  ":" @punctuation.delimiter)

; Stanzas and actions
(program
  (list
    .
    (symbol) @keyword))

(program
  .
  (list
    .
    (symbol) @keyword.directive
    .
    (symbol)
    (number)))

((list
  .
  (symbol) @function)
  (#any-of? @function "bash"
    "cat" "chdir" "cmp" "copy" "copy#" "copy_files" "copy_files#" "diff" "diff?" "echo" "ignore-outputs"
    "ignore-stderr" "ignore-stdout" "no-infer" "pipe-outputs" "pipe-stdout" "progn" "run" "setenv" "system"
    "with-accepted-exit-codes" "with-outputs-to" "with-stderr-to" "with-stdin-from" "with-stdout-to"
    "write-file"))

((list
  .
  (symbol) @keyword.operator)
  (#any-of? @keyword.operator "and" "not" "or" "=" "<>" ">=" "<=" ">" "<"))

[
  "("
  ")"
] @punctuation.bracket
