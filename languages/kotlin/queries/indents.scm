; Started from Helix's (MPL-2.0).

[
  (catch_block)
  (context_receiver)
  (finally_block)
  (when_expression)
] @indent

[
  ">"
  "]"
  "}"
] @outdent

; The parentheses of a condition are of no node
(")" @outdent
  (#not-has-parent? @outdent "do_while_statement" "for_statement" "if_expression" "while_statement"))

; A brace in a line of its own
("{" @outdent
  (#first-on-line? @outdent)
  (#has-parent? @outdent
    "anonymous_initializer" "class_body" "control_structure_body" "enum_class_body" "function_body"
    "secondary_constructor"))

[
  (multiline_comment)
  (string_literal)
] @opaque

; What a head has goes from where the head starts, and an annotation can be in the lines above
(anonymous_function
  "fun" @anchor
  (function_body
    "{") @indent)

(anonymous_initializer
  "init" @anchor) @indent

(class_declaration
  [
    "class"
    "interface"
  ] @anchor
  [
    ":"
    (class_body)
    (delegation_specifier)
    (enum_class_body)
    (primary_constructor)
    (type_constraints)
  ] @indent)

(companion_object
  "companion" @anchor
  [
    ":"
    (class_body)
    (delegation_specifier)
  ] @indent)

(enum_entry
  (simple_identifier) @anchor
  (class_body) @indent)

(function_declaration
  "fun" @anchor
  [
    ":"
    (function_body
      "{")
    (type_constraints)
  ] @indent)

; fun
;     A.b()
((function_declaration
  "fun" @anchor
  receiver: (_) @_receiver) @indent
  (#not-same-line? @anchor @_receiver))

(getter
  "get" @anchor
  (function_body
    "{") @indent)

(object_declaration
  "object" @anchor
  [
    ":"
    (class_body)
    (delegation_specifier)
  ] @indent)

(object_literal
  "object" @anchor
  [
    ":"
    (class_body)
    (delegation_specifier)
  ] @indent)

(property_declaration
  (binding_pattern_kind) @anchor
  [
    (getter)
    (setter)
    (type_constraints)
  ] @indent)

(secondary_constructor
  "constructor" @anchor) @indent

(setter
  "set" @anchor
  (function_body
    "{") @indent)

; if (
;     a
; )
([
  (do_while_statement
    "(" @anchor
    .
    (_) @indent)
  (if_expression
    "(" @anchor
    .
    (_) @indent)
  (while_statement
    "(" @anchor
    .
    (_) @indent)
]
  (#not-same-line? @anchor @indent))

; if (a)
;     b
(if_expression
  "if" @anchor
  consequence: (control_structure_body) @indent)

(if_expression
  "else" @anchor
  alternative: (control_structure_body
    "{") @indent)

((if_expression
  "else" @anchor
  alternative: (control_structure_body
    .
    (_) @_body) @indent)
  (#not-kind-eq? @_body "if_expression"))

(do_while_statement
  "do" @anchor
  (control_structure_body) @indent)

(for_statement
  "for" @anchor
  (control_structure_body) @indent)

(try_expression
  "try" @anchor
  (control_structure_body) @indent)

(when_entry
  "->" @anchor
  (control_structure_body) @indent)

(while_statement
  "while" @anchor
  (control_structure_body) @indent)

; What goes below its sign
([
  (assignment
    [
      "%="
      "*="
      "+="
      "-="
      "/="
      "="
    ] @anchor
    .
    [
      (line_comment)
      (multiline_comment)
    ]*
    .
    (_) @indent)
  (class_parameter
    "=" @anchor
    .
    [
      (line_comment)
      (multiline_comment)
    ]*
    .
    (_) @indent)
  (function_body
    "=" @anchor
    .
    [
      (line_comment)
      (multiline_comment)
    ]*
    .
    (_) @indent)
  (function_type
    "->" @anchor
    .
    (_) @indent)
  (function_value_parameters
    "=" @anchor
    .
    [
      (line_comment)
      (multiline_comment)
    ]*
    .
    (_) @indent)
  (property_declaration
    "=" @anchor
    .
    [
      (line_comment)
      (multiline_comment)
    ]*
    .
    (_) @indent)
  (type_alias
    "=" @anchor
    .
    (_) @indent)
  (value_argument
    "=" @anchor
    .
    [
      (line_comment)
      (multiline_comment)
    ]*
    .
    (_) @indent)
]
  (#not-same-line? @anchor @indent))

; a ||
;     b
([
  (additive_expression)
  (as_expression)
  (check_expression)
  (comparison_expression)
  (conjunction_expression)
  (disjunction_expression)
  (elvis_expression)
  (equality_expression)
  (infix_expression)
  (multiplicative_expression)
  (range_expression)
] @indent
  (#not-held-by? @indent "do_while_statement" "if_expression" "while_statement"))

([
  (additive_expression)
  (as_expression)
  (check_expression)
  (comparison_expression)
  (conjunction_expression)
  (disjunction_expression)
  (elvis_expression)
  (equality_expression)
  (infix_expression)
  (multiplicative_expression)
  (range_expression)
] @indent
  (#not-first-on-line? @indent))

; a
;     .b()
([
  (call_expression)
  (indexing_expression)
  (navigation_expression)
  (postfix_expression)
] @indent
  (#breaks-in? @indent "navigation_expression"))

; What is left open
(ERROR
  [
    (class_body)
    (control_structure_body
      "{")
    (enum_class_body)
    (function_body
      "{")
  ] @indent)

(ERROR
  [
    "%="
    "*="
    "+="
    "-="
    "->"
    "/="
    ":"
    "="
    "do"
    "else"
  ] @indent @extend)

(ERROR
  [
    "for"
    "if"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

; a ||
;     b
(ERROR
  (_) @anchor
  .
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    "?:"
    "||"
  ] @indent @extend)

((ERROR
  [
    "if"
    "while"
  ]
  "(" @_before
  .
  (_) @anchor
  .
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    "?:"
    "||"
  ] @align @extend)
  (#first-on-line? @anchor))

; class A :
;     B {
(ERROR
  [
    "class"
    "interface"
    "object"
  ] @opener
  ":") @indent @extend

(ERROR
  [
    (delegation_specifier)
    (type_constraints)
  ] @_last
  .
  "{" @opener)

((ERROR
  [
    (delegation_specifier)
    (type_constraints)
  ] @_last
  .
  "{" @outdent)
  (#first-on-line? @outdent))

; a.b
;     .c()
([
  (navigation_expression)
  (simple_identifier)
] @indent @extend
  (#match? @indent "^[\\w.?]+$")
  (#not-has-parent? @indent enum_entry)
  (#first-on-line? @indent))

; val a: B
;     get() = c
([
  (class_body
    (property_declaration
      (variable_declaration
        (_)
        (_)) .) @indent @extend)
  (source_file
    (property_declaration
      (variable_declaration
        (_)
        (_)) .) @indent @extend)
]
  (#not-match? @indent "\\b(abstract|expect|lateinit)\\b"))

((ERROR
  (modifiers) @_before
  .
  (binding_pattern_kind) @opener
  .
  (variable_declaration
    (_)
    (_)) .) @indent @extend
  (#not-match? @_before "\\b(abstract|expect|lateinit)\\b"))
