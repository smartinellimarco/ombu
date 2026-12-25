; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (case_statement)
  (enumerator_list)
  (expression_statement)
  (field_declaration_list)
  (init_declarator)
  (parameter_list)
  (return_statement)
] @indent

; The cases of a switch are at its level, and so is what is in a `namespace` or in an `extern "C"`
[
  (declaration_list
    "{" @opener)
  (switch_statement
    body: (compound_statement
      "{" @opener))
]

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

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (macro_statement
    .
    _ @anchor
    body: (_) @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "comment" "compound_statement"))

((else_clause
  "else" @anchor
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "comment" "compound_statement" "if_statement"))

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

((for_statement
  "(" @anchor
  .
  _ @_first
  [
    condition: (_)
    update: (_)
  ] @align)
  (#same-line? @anchor @_first)
  (#not-same-line? @anchor @align)
  (#offset! @anchor 0 1 0 1))

((comma_expression
  left: (_) @anchor
  right: (_) @align)
  (#not-same-line? @anchor @align))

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

; A macro of several lines goes in from its `#define`, which can be in the first column of a function
([
  (preproc_def
    "#define" @anchor)
  (preproc_function_def
    "#define" @anchor)
] @align
  (#match? @align "\\\\\r?\n"))

([
  (preproc_def)
  (preproc_function_def)
] @indent.always
  (#match? @indent.always "\\\\\r?\n"))

; What is left open
([
  (compound_statement
    open: _ @_open)
  (declaration_list
    open: _ @_open)
  (enumerator_list
    open: _ @_open)
  (field_declaration_list
    open: _ @_open)
] @extend
  (#not-eq? @_open ""))

([
  (do_statement
    "do" @indent @extend .)
  (else_clause
    "else" @indent @extend .)
  (for_statement
    ")" @indent @extend .)
  (if_statement
    condition: (_
      ")" @indent @extend) .)
  (while_statement
    condition: (_
      ")" @indent @extend) .)
]
  (#not-eq? @extend ""))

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

; The parser makes up the `;` of a body that isn't there
([
  (for_statement
    ")" @indent @extend
    .
    body: (_) @_nothing)
  (if_statement
    condition: (_
      ")" @indent @extend)
    consequence: (_) @_nothing)
  (while_statement
    condition: (_
      ")" @indent @extend)
    body: (_) @_nothing)
]
  (#eq? @_nothing ""))

(ERROR
  "switch" @_before
  .
  (parenthesized_expression)
  .
  "{" @opener)

(ERROR
  "(" @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

((ERROR
  "for" @_before
  .
  "(" @opener @anchor
  .
  ";") @align @extend
  (#offset! @anchor 0 1 0 1))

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
  ] @align @extend
  (#not-kind-eq? @anchor
    "primitive_type" "sized_type_specifier" "storage_class_specifier" "struct_specifier" "type_identifier"
    "type_qualifier"))

(ERROR
  "?" @opener @anchor
  .
  (_) @align @extend)

; The branches of a conditional that cuts a statement stay as they are
[
  (comment)
  (preproc_rest)
  (skipped_group)
  (string_literal)
] @opaque
