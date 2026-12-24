; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array_literal)
  (array_type)
  (attribute)
  (block)
  (class_body)
  (computed_property)
  (dictionary_literal)
  (dictionary_type)
  (enum_class_body)
  (enum_type_parameters)
  (function_body)
  (lambda_literal)
  (parameters)
  (protocol_body)
  (protocol_property_requirements)
  (switch_entry)
  (tuple_expression)
  (tuple_type)
  (type_arguments)
  (type_parameters)
  (value_arguments)
  (willset_didset_block)
] @indent

[
  ")"
  ">"
  "]"
] @outdent

[
  (multi_line_string_literal)
  (multiline_comment)
  (raw_string_literal)
] @opaque

("}" @outdent
  (#not-has-parent? @outdent "switch_statement"))

; What goes below a `case`, before it has anything
(switch_entry
  ":" @indent @extend)

; if
;   a,
;   b
; {
(guard_statement
  "guard" @anchor
  condition: (_) @indent @extend)

(guard_statement
  "guard" @anchor
  "," @indent @extend)

(guard_statement
  "guard" @indent @extend)

(if_statement
  "if" @anchor
  condition: (_) @indent @extend)

(if_statement
  "if" @anchor
  "," @indent @extend)

(if_statement
  "if" @indent @extend)

(while_statement
  "while" @anchor
  condition: (_) @indent @extend)

(while_statement
  "while" @anchor
  "," @indent @extend)

(while_statement
  "while" @indent @extend)

; where
;   A: B
(type_constraints) @indent

(class_declaration
  declaration_kind: _ @anchor
  (inheritance_specifier) @indent)

(protocol_declaration
  "protocol" @anchor
  (inheritance_specifier) @indent)

[
  (additive_expression)
  (as_expression)
  (bitwise_operation)
  (check_expression)
  (comparison_expression)
  (conjunction_expression)
  (disjunction_expression)
  (equality_expression)
  (infix_expression)
  (multiplicative_expression)
  (nil_coalescing_expression)
  (range_expression)
  (ternary_expression)
] @indent

; a:
;   b
((dictionary_literal
  key: (_) @anchor
  .
  [
    (comment)
    (multiline_comment)
  ]*
  .
  value: (_) @indent)
  (#not-same-line? @anchor @indent))

((parameter
  ":" @anchor
  .
  [
    (comment)
    (multiline_comment)
  ]*
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

((value_argument
  name: (_) @anchor
  value: (_) @indent)
  (#not-same-line? @anchor @indent))

; A chain that goes on in the next line
([
  (navigation_expression
    target: (_) @_object
    suffix: (navigation_suffix
      "." @_dot))
  (call_expression
    .
    (navigation_expression
      target: (_) @_object
      suffix: (navigation_suffix
        "." @_dot)))
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

((call_expression
  .
  (navigation_expression
    target: (call_expression
      (call_suffix
        (value_arguments
          ")" @_end)
        .))
    suffix: (navigation_suffix
      "." @_dot))) @indent
  (#not-same-line? @_end @_dot))

((assignment
  "=" @_sign
  result: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((property_declaration
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; a(b: c,
;   d: e)
([
  (parameters
    .
    (_) @anchor)
  (value_arguments
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

; What comes after a case is still in it, until something leaves it
(switch_entry) @extend

(switch_entry
  (statements
    (control_transfer_statement) .) .) @extend.prevent-once

; What is left open
(ERROR
  [
    "&&"
    "+"
    "->"
    ":"
    "<"
    "="
    "?"
    (where_keyword)
    "||"
  ] @indent @extend)

(ERROR
  [
    "guard"
    "if"
    "while"
  ] @opener) @indent @extend

; Its `{` opens the level the conditions had
(ERROR
  [
    "guard"
    "if"
    "while"
  ] @anchor
  "{" @opener) @indent @extend

(ERROR
  "switch"
  .
  (_)
  .
  "{" @opener) @indent.none
