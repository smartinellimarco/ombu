; From Helix (MPL-2.0).

[
  (grammar
    name: (identifier) @type)
  (super_grammar
    name: (identifier) @type)
]

; Rules: those that start with a capital skip the blanks
(term
  base: (identifier) @function)

(rule
  name: (identifier) @function)

(rule_descr) @string.special

(case_name
  "--" @punctuation.delimiter
  (identifier) @label)

(formals
  (identifier) @variable.parameter)

((term
  base: (identifier) @function.builtin)
  (#any-of? @function.builtin "EmptyListOf"
    "ListOf" "NonemptyListOf" "alnum" "any" "applySyntactic" "caseInsensitive" "digit" "emptyListOf" "end"
    "hexDigit" "letter" "listOf" "lower" "nonemptyListOf" "space" "unicodeLtmo" "upper"))

; Literals
[
  (one_char_terminal)
  (terminal_string)
] @string

(escape_char) @constant.character.escape

; Signs
[
  "<:"
  (define)
  (extend)
  (override)
  ".."
  "|"
  (lexification)
  (lookahead)
  (negative_lookahead)
  (one_or_more)
  (super_splice)
  (zero_or_more)
  (zero_or_one)
] @operator

"," @punctuation.delimiter

[
  "("
  ")"
  "<"
  ">"
  "{"
  "}"
] @punctuation.bracket

(rule_descr
  [
    "("
    ")"
  ] @string.special)

(singleline_comment) @comment.line

(multiline_comment) @comment.block
