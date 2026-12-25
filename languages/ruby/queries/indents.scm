; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (assignment)
  (begin)
  (binary)
  (call)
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

; The body of a block counts from the line of the name it's given to, however many its arguments take
(call
  method: (_) @anchor
  block: (_) @indent)

(lambda
  (_) @indent)

; What goes after `a b,` and `a(b,` goes under the `b`
((argument_list
  .
  (_) @anchor) @align
  (#same-line? @align @anchor))

(chained_string
  .
  (_) @anchor) @align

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
    "+"
    "."
    ":"
    "="
    "?"
    "||"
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
