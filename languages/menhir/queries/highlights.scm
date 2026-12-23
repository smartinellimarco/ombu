; From nvim-treesitter (Apache-2.0).

[
  "%attribute"
  "%inline"
  "%left"
  "%merge"
  "%nonassoc"
  "%on_error_reduce"
  "%parameter"
  "%prec"
  "%public"
  "%right"
  "%start"
  "%token"
  "%type"
  "let"
] @keyword

"%%" @keyword.directive

; A name in capitals is a token, and any other one is a rule
(uid) @constant

(lid) @function

(qid) @string

(funcall) @function.macro

; The parameters of a rule
(old_rule
  (symbol)
  "("
  (symbol) @variable.parameter)

(new_rule
  "("
  (symbol) @variable.parameter)

; a = expr
(producer
  (lid) @variable)

(pattern
  (lid) @variable)

(ocaml_type) @type

[
  (equality_symbol)
  (modifier)
  "="
  "_"
  "|"
  "~"
] @operator

[
  ","
  ":"
  ";"
] @punctuation.delimiter

[
  "%[@"
  "%{"
  "%}"
  "("
  ")"
  "<"
  ">"
  "[@"
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  (comment)
  (ocaml_comment)
] @comment.block

(line_comment) @comment.line
