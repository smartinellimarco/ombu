; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (array)
  (assignment)
  (begin)
  (binary)
  (call)
  (case)
  (case_match)
  (class)
  (for)
  (hash)
  (if)
  (method)
  (method_parameters)
  (module)
  (parenthesized_statements)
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
  (_) @opener @anchor
  .
  [
    "&&"
    "+"
    "-"
    "||"
  ] @align @extend)

(ERROR
  "in" @opener
  .
  (_) @indent @extend)

; f a,
;   b
((call
  (argument_list) @anchor)
  .
  (ERROR
    ","
    .) @align @extend)

((ERROR
  "elsif"
  .
  (binary
    (_) @_operand .) @align @anchor @extend)
  (#match? @_operand "^\\s*$"))

[
  (comment)
  (heredoc_body)
  (string)
] @opaque
