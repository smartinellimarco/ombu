; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (case_statement)
  (declaration_list)
  (enumerator_list)
  (expression_statement)
  (field_declaration_list)
  (init_declarator)
  (initializer_list)
  (parameter_list)
  (preproc_params)
  (return_statement)
] @indent

; The cases of a switch are at its level
((compound_statement) @indent
  (#not-has-parent? @indent "switch_statement"))

((_
  "}" @outdent) @_block
  (#not-has-parent? @_block "switch_statement"))

[
  ")"
  "]"
] @outdent

; What comes after a case, or below its `:`, is still in it, until something leaves it
(case_statement) @extend

(case_statement
  ":" @indent @extend)

(case_statement
  [
    (break_statement)
    (compound_statement)
    (continue_statement)
    (goto_statement)
    (return_statement)
  ] @extend.prevent-once .)

; Bodies without braces
((if_statement
  consequence: (_) @_body
  !alternative) @indent
  (#not-kind-eq? @_body "compound_statement"))

((if_statement
  consequence: (_) @indent
  alternative: (_)) @anchor
  (#not-kind-eq? @indent "compound_statement"))

((else_clause
  (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement")
  (#not-kind-eq? @_body "if_statement"))

((for_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

((macro_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

((while_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

((do_statement
  body: (_) @indent) @anchor
  (#not-kind-eq? @indent "compound_statement"))

; What follows the first one on the line of the bracket goes below it
([
  (argument_list
    .
    (_) @anchor)
  (gnu_asm_expression
    "("
    .
    (_) @anchor)
  (parameter_list
    .
    (_) @anchor)
  (parenthesized_expression
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

(declaration
  type: (_)
  .
  declarator: (_) @anchor
  .
  ","
  (#same-line? @align @anchor)) @align

; An expression goes on below where it starts, and a chain of `<<` one level in
[
  (binary_expression
    operator: [
      "!="
      "%"
      "&"
      "&&"
      "*"
      "+"
      "-"
      "/"
      "<"
      "<="
      "=="
      ">"
      ">="
      "^"
      "|"
      "||"
    ])
  (concatenated_string)
] @anchor @align

((conditional_expression
  "?" @anchor) @align
  (#same-line? @align @anchor))

; Labels are one level out, and directives at the margin
(labeled_statement
  label: (statement_identifier) @outdent)

[
  "#define"
  "#elif"
  "#elifdef"
  "#elifndef"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#include"
  (preproc_directive)
] @margin

; A macro of several lines
([
  (preproc_def
    value: (preproc_arg) @_value)
  (preproc_function_def
    value: (preproc_arg) @_value)
] @indent.always
  (#match? @_value "\\\\\r?\n"))

; What is left open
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
    "?"
    "do"
    "else"
  ] @indent @extend)

(ERROR
  "switch"
  .
  (parenthesized_expression)
  .
  "{" @opener) @indent.none

(ERROR
  "(" @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

(ERROR
  (_) @opener @anchor
  .
  [
    "!="
    "%"
    "&"
    "&&"
    "*"
    "+"
    "-"
    "/"
    "<="
    "=="
    ">"
    ">="
    "^"
    "|"
    "||"
  ] @align @extend)

(ERROR
  "?" @opener @anchor
  .
  (_) @align @extend)

; The branches of a conditional that cuts a statement stay as they are
[
  (comment)
  (preproc_rest)
  (string_literal)
] @opaque

; A `\` at the end of the text leaves nothing to read after it
((ERROR
  "#define" @anchor
  (ERROR) @indent @extend .)
  (#match? @extend "^\\s*$"))
