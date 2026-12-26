; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (assignment)
  (begin)
  (binary)
  (case)
  (case_match)
  (class)
  (for)
  (if)
  (method)
  (method_parameters)
  (module)
  (regex)
  (singleton_class)
  (singleton_method)
  (string_array)
  (symbol_array)
  (unless)
  (until)
  (while)
] @indent

; a b
;   .c
;   .d e.f
;   .g
((call) @indent
  (#not-held-by? @indent "argument_list" "call"))

((argument_list) @indent
  (#not-breaks-first-in? @indent "call"))

(argument_list
  "("
  (call) @indent)

; a ||=
;   b
; c:
;   d
((operator_assignment
  left: (_) @anchor
  right: (_) @_value) @indent
  (#not-same-line? @anchor @_value))

((pair
  key: (_) @anchor
  value: (_) @_value) @indent
  (#not-same-line? @anchor @_value))

; The body of a block counts from the line of the name it's given to, however many its arguments take
(call
  method: (_) @anchor
  block: (_) @indent)

(lambda
  (_) @indent)

; What goes after `a b,` and `a(b,` goes under the `b`, and not what is in it, as in `private def a`
((argument_list
  .
  (_) @anchor) @align
  (#same-line? @align @anchor)
  (#not-kind-eq? @anchor "begin" "case" "case_match" "if" "method" "singleton_method" "unless" "until" "while")
  (#not-breaks-first-in? @align "call"))

((chained_string
  .
  (_) @anchor) @align
  (#not-has-parent? @align "block_body" "body_statement" "else" "then"))

; As what goes on in a statement of its own
((chained_string) @indent
  (#has-parent? @indent "block_body" "body_statement" "else" "then"))

(exceptions
  .
  (_) @anchor) @align

((method_parameters
  .
  (_) @anchor) @align
  (#same-line? @align @anchor))

; The rest of a condition goes under where it starts: `if a &&`
(_
  condition: (binary) @align @anchor)

[
  ")"
  "]"
  "}"
  "else"
  "elsif"
  "end"
  "ensure"
  "rescue"
  "when"
  (in_clause)
] @outdent

(regex
  "/"
  "/" @outdent)

; What is left open
(ERROR
  [
    "begin"
    "case"
    "class"
    "def"
    "do"
    "for"
    "if"
    "module"
    "unless"
    "until"
    "while"
  ] @opener) @indent @extend

(ERROR
  [
    "&&"
    "&&="
    "+"
    "+="
    "-="
    "."
    ":"
    "="
    "?"
    "||"
    "||="
  ] @indent @extend)

(ERROR
  (_) @anchor
  .
  [
    "!="
    "&&"
    "*"
    "+"
    "-"
    "/"
    "<<"
    "=="
    "||"
    "and"
    "or"
  ] @indent @extend .)

; a ||=
;   b
((operator_assignment
  right: (_) @_nothing) @indent @extend
  (#match? @_nothing "^\\s*$"))

; f(
;   a:
;     b
(pair
  ":" @indent @extend .)

; rescue A,
;        B
(ERROR
  "rescue"
  (_) @anchor
  .
  "," @align @extend .)

; a = %r{
(ERROR
  "=" @_before
  .
  "/" @indent @extend .)

; if a &&
;    b
(ERROR
  [
    "elsif"
    "if"
    "unless"
    "until"
    "while"
  ] @_before
  .
  (_) @anchor
  .
  [
    "&&"
    "+"
    "-"
    "||"
    "and"
    "or"
  ] @align @extend .)

; f(a,
;   b
((ERROR
  "(" @opener
  .
  (_) @anchor
  ",") @align @extend
  (#same-line? @opener @anchor))

; def a
;   b c,
;     d
((ERROR
  (identifier) @_name
  .
  (_) @anchor
  [
    "&&"
    "*"
    "+"
    ","
    "-"
    "<<"
    "||"
  ] @align @extend .)
  (#next-to? @_name @anchor)
  (#same-line? @_name @anchor)
  (#same-line? @anchor @align))

(ERROR
  "in" @opener
  .
  (_) @indent @extend)

; f a,
;   b
[
  (_
    (call
      (argument_list) @anchor)
    .
    (ERROR
      ","
      .) @align @extend)
  (ERROR
    (call
      (argument_list) @anchor)
    .
    (ERROR
      ","
      .) @align @extend)
]

((ERROR
  "elsif" @_before
  .
  (binary
    (_) @_operand .) @align @anchor @extend)
  (#match? @_operand "^\\s*$"))

[
  (comment)
  (heredoc_body)
  (string)
] @opaque
