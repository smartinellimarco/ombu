; inherits: _semicolon
[
  (arguments)
  (expression_statement)
  (index_expression)
  (parameters)
  (return_statement)
] @indent

[
  (funcenum
    "{" @anchor)
  (property
    "{" @anchor)
  (switch_statement
    "{" @anchor)
  (typeset
    "{" @anchor)
] @indent

((variable
  value: (_) @_value) @indent
  (#not-kind-eq? @_value "array"))

[
  ")"
  "]"
  "}"
] @outdent

; What goes below a `case`, before it has anything
(switch_case
  ":" @indent @extend)

; Bodies with no braces
((switch_case
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((if_statement
  consequence: (_) @_body
  .) @indent
  (#not-kind-eq? @_body "block"))

((if_statement
  consequence: (_) @indent
  (else_clause)) @anchor
  (#not-kind-eq? @indent "block"))

((else_clause
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block" "if_statement"))

((for_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((while_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((do_statement
  body: (_) @indent) @anchor
  (#not-kind-eq? @indent "block"))

; What follows the first one on the line of the bracket goes below it
([
  (arguments
    .
    (_) @anchor)
  (parameters
    .
    (_) @anchor)
  (parenthesized_expression
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

; An expression goes on below where it starts
(binary_expression) @anchor @align

((conditional_expression
  "?" @anchor) @align
  (#same-line? @align @anchor))

; Directives go at the margin
[
  "#define"
  "#else"
  "#elseif"
  "#endif"
  "#if"
  "#include"
  "#tryinclude"
  (preproc_name)
] @margin

; A macro of many lines
((preproc_define
  value: (preproc_arg) @_value) @indent.always
  (#match? @_value "\\\\\r?\n"))

; What is left open
((for_statement
  "for" @anchor
  ")" @indent @extend
  .
  (empty_statement) @_nothing)
  (#match? @_nothing "^\\s*$"))

(ERROR
  [
    "if"
    "switch"
    "while"
  ] @opener
  .
  (parenthesized_expression) @indent @extend)

(ERROR
  "for" @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "="
    "do"
    "else"
  ] @indent @extend)

(ERROR
  [
    "case"
    "default"
  ] @opener
  ":" @indent @extend)

; The branches of a conditional that cuts a statement stay as they are
[
  (comment)
  (preproc_branches)
  (string)
] @opaque
