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
  "case" @anchor
  ":" @indent @extend)

; case let .a(b)
; where c:
(switch_entry
  (where_keyword) @outdent)

; if
;   a,
;   b
; {
(guard_statement
  "guard" @anchor
  condition: (_) @indent @extend)

(guard_statement
  "guard" @anchor
  "="
  .
  (_) @indent @extend)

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
  "="
  .
  (_) @indent @extend)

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
  "="
  .
  (_) @indent @extend)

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

(ternary_expression) @indent

; a =
;   b
;   && c
([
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
] @indent
  (#not-has-parent? @indent "assignment" "property_declaration" "tuple_expression"))

([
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
] @indent
  (#not-first-on-line? @indent))

; Some have them with the code and some in the first column
(directive) @aside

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
  ":" @_sign
  .
  [
    (comment)
    (multiline_comment)
  ]*
  .
  (_) @_first) @indent
  (#not-same-line? @_sign @_first))

((value_argument
  name: (_) @_name
  value: (_) @_value) @indent
  (#not-same-line? @_name @_value))

; func a()
;   -> B
(function_declaration
  "func" @anchor
  (throws) @indent)

((function_declaration
  "func" @anchor
  "->" @indent @_arrow
  .
  (_) @indent)
  (#first-on-line? @_arrow))

(init_declaration
  "init" @anchor
  (throws) @indent)

; var a:
;   B
((property_declaration
  (value_binding_pattern) @anchor
  (type_annotation
    ":" @_sign
    .
    (_) @_type)) @indent
  (#not-same-line? @_sign @_type))

; a.b
;   .c()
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
        [
          (lambda_literal
            "}" @_end)
          (value_arguments
            ")" @_end)
        ]
        .))
    suffix: (navigation_suffix
      "." @_dot))) @indent
  (#not-same-line? @_end @_dot)
  (#not-first-on-line? @_end))

;   .c()
;   .d()
((call_expression
  .
  (navigation_expression
    target: (call_expression
      .
      (navigation_expression
        suffix: (navigation_suffix
          "." @anchor)))
    suffix: (navigation_suffix
      "." @_dot))) @align
  (#first-on-line? @anchor)
  (#first-on-line? @_dot))

; a {
; }
; .b()
((call_expression
  .
  (navigation_expression
    target: (call_expression
      (call_suffix
        [
          (lambda_literal
            "}" @anchor)
          (value_arguments
            ")" @anchor)
        ]
        .)))) @align
  (#first-on-line? @anchor))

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
  ]
  "{" @opener) @indent @extend

(ERROR
  "switch"
  .
  (_)
  .
  "{" @opener) @indent.none
