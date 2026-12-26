; inherits: _semicolon
; As `dart format` writes it, by dart_style's `Indent`: each expression that goes on below goes two levels in, apart from
; the others and from what brackets open, and a block or a cascade goes one.
; https://github.com/dart-lang/dart_style/blob/main/lib/src/back_end/code_writer.dart

; What is in the parens of an `if` goes as far as an expression in it says
((_
  [
    "for"
    "if"
    "switch"
    "while"
  ]
  "(" @opener
  .
  (_) @_first)
  (#same-line? @opener @_first))

((for_loop_parts
  "(" @opener
  .
  (_) @_first)
  (#same-line? @opener @_first))

((parenthesized_expression
  "(" @opener
  .
  (_) @_first)
  (#same-line? @opener @_first))

; `(a, {` opens once
(named_parameter_types
  "{" @opener)

(named_parameter_types
  "}" @outdent)

(optional_formal_parameters
  [
    "["
    "{"
  ] @opener)

(optional_formal_parameters
  [
    "]"
    "}"
  ] @outdent)

(optional_positional_parameter_types
  "[" @opener)

(optional_positional_parameter_types
  "]" @outdent)

((for_loop_parts
  "in" @indent.always.twice) @anchor
  (#first-on-line? @indent.always.twice))

; Bodies without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (for_element
    "for" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (if_element
    "if" @anchor
    consequence: (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#not-kind-eq? @indent "block"))

([
  (if_element
    "else" @anchor
    alternative: (_) @indent)
  (if_statement
    "else" @anchor
    alternative: (_) @indent)
]
  (#not-kind-eq? @indent "block" "if_element" "if_statement"))

([
  (if_element
    "else" @anchor
    alternative: (if_element) @indent)
  (if_statement
    "else" @anchor
    alternative: (if_statement) @indent)
]
  (#not-same-line? @anchor @indent))

; What comes after a case is still in it, until something leaves it
[
  (switch_statement_case)
  (switch_statement_default)
] @indent @extend

([
  (switch_statement_case
    [
      (break_statement)
      (continue_statement)
      (expression_statement
        [
          (rethrow_expression)
          (throw_expression)
        ])
      (return_statement)
    ] .)
  (switch_statement_default
    [
      (break_statement)
      (continue_statement)
      (expression_statement
        [
          (rethrow_expression)
          (throw_expression)
        ])
      (return_statement)
    ] .)
] @extend.prevent-once)

; Below a sign
([
  (assignment_expression
    left: (_) @anchor
    right: (_) @indent.always.twice)
  (assignment_expression_without_cascade
    left: (_) @anchor
    right: (_) @indent.always.twice)
  (cascade_section
    "=" @anchor
    .
    (_) @indent.always.twice)
  (field_initializer
    "=" @anchor
    .
    (_) @indent.always.twice)
  (function_body
    "=>" @anchor
    .
    (_) @indent.always.twice)
  (function_expression_body
    "=>" @anchor
    .
    (_) @indent.always.twice)
  (initialized_identifier
    "=" @anchor
    .
    (_) @indent.always.twice)
  (initialized_variable_definition
    "=" @anchor
    value: (_) @indent.always.twice)
  (named_argument
    (label) @anchor
    .
    (_) @indent.always.twice)
  (pair
    ":" @anchor
    value: (_) @indent.always.twice)
  (pattern_assignment
    "=" @anchor
    .
    (_) @indent.always.twice)
  (pattern_variable_declaration
    "=" @anchor
    .
    (_) @indent.always.twice)
  (record_field
    (label) @anchor
    .
    (_) @indent.always.twice)
  (redirecting_factory_constructor_signature
    "=" @anchor
    .
    (_) @indent.always.twice)
  (static_final_declaration
    "=" @anchor
    .
    (_) @indent.always.twice)
  (type_alias
    "=" @anchor
    .
    (_) @indent.always.twice)
]
  (#not-same-line? @anchor @indent.always.twice))

((switch_expression_case
  "=>" @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

; An expression cut at its operators. Below a sign, its operands are one under the other
([
  (additive_expression)
  (bitwise_and_expression)
  (bitwise_or_expression)
  (bitwise_xor_expression)
  (conditional_expression)
  (equality_expression)
  (if_null_expression)
  (logical_and_expression)
  (logical_or_expression)
  (multiplicative_expression)
  (relational_expression)
  (shift_expression)
  (type_cast_expression)
  (type_test_expression)
] @indent.always.twice
  (#outermost? @indent.always.twice)
  (#breaks-in? @indent.always.twice)
  (#not-has-parent? @indent.always.twice
    "assignment_expression" "assignment_expression_without_cascade" "cascade_section" "field_initializer" "function_body"
    "function_expression_body" "initialized_identifier" "initialized_variable_definition" "named_argument" "pair"
    "pattern_assignment" "pattern_variable_declaration" "record_field" "static_final_declaration"))

([
  (additive_expression)
  (bitwise_and_expression)
  (bitwise_or_expression)
  (bitwise_xor_expression)
  (conditional_expression)
  (equality_expression)
  (if_null_expression)
  (logical_and_expression)
  (logical_or_expression)
  (multiplicative_expression)
  (relational_expression)
  (shift_expression)
  (type_cast_expression)
  (type_test_expression)
] @indent.always.twice
  (#breaks-in? @indent.always.twice)
  (#not-first-on-line? @indent.always.twice)
  (#has-parent? @indent.always.twice
    "assignment_expression" "assignment_expression_without_cascade" "cascade_section" "field_initializer" "function_body"
    "function_expression_body" "initialized_identifier" "initialized_variable_definition" "named_argument" "pair"
    "pattern_assignment" "pattern_variable_declaration" "record_field" "static_final_declaration"))

; `? a(` goes one more, by the width of the sign
(conditional_expression
  "?" @opener
  consequence: (_) @closer) @indent.always

((conditional_expression
  ":" @opener
  alternative: (_) @_last) @indent.always
  (#not-kind-eq? @_last "conditional_expression"))

; a
;     .b()
((selector_expression) @indent.always.twice
  (#outermost? @indent.always.twice)
  (#breaks-in? @indent.always.twice))

; a
;   ..b()
((cascade_expression) @indent.always
  (#breaks-in? @indent.always))

; What goes on below its first line
[
  (combinator)
  (import_specification)
  (library_export)
  (interfaces)
  (mixins)
  (on_clause)
] @indent.always.twice

([
  (class_definition
    [
      interfaces: (_) @indent.always.twice
      superclass: (_) @indent.always.twice
    ])
  (enum_declaration
    [
      (interfaces) @indent.always.twice
      (mixins) @indent.always.twice
    ])
  (mixin_declaration
    [
      (interfaces) @indent.always.twice
      (on_clause) @indent.always.twice
    ])
] @anchor
  (#first-on-line? @indent.always.twice))

((class_definition
  superclass: (superclass
    (mixins) @indent.always.twice) @_superclass) @anchor
  (#first-on-line? @indent.always.twice)
  (#not-first-on-line? @_superclass))

((initialized_variable_definition
  (initialized_identifier) @indent.always.twice) @anchor
  (#first-on-line? @indent.always.twice))

((initialized_identifier_list
  (initialized_identifier) @indent.always.twice) @anchor
  (#first-on-line? @indent.always.twice))

((string_literal) @indent.always.twice
  (#not-first-on-line? @indent.always.twice))

; A(this.a)
;   : b = a,
;     super();
((declaration
  [
    (initializers)
    (redirection)
  ] @indent) @anchor
  (#first-on-line? @indent))

((method_signature
  (initializers) @indent) @anchor
  (#first-on-line? @indent))

(initializers
  .
  ":"
  .
  (initializer_list_entry) @anchor) @align.always

(redirection
  ":"
  .
  (_) @anchor) @align.always

; What is left open
(ERROR
  [
    "for"
    "if"
    "switch"
    "while"
  ] @_before
  .
  "(" @opener) @indent.twice @extend

(ERROR
  [
    "for"
    "if"
    "switch"
    "while"
  ] @opener
  .
  "("
  ")" @indent @extend)

(ERROR
  [
    ":"
    "do"
    "else"
  ] @indent @extend)

(ERROR
  [
    "="
    "=>"
    "?"
    (label)
  ] @indent.twice @extend)

; An operand below a sign has the next one under it, and one that is cut in lines already goes in
((ERROR
  (_) @_left
  .
  [
    "&"
    "??"
    "^"
    "|"
    (additive_operator)
    (equality_operator)
    (logical_and_operator)
    (logical_or_operator)
    (multiplicative_operator)
    (relational_operator)
    (shift_operator)
  ] @indent.twice @extend)
  (#not-first-on-line? @_left)
  (#not-breaks-in? @_left))

((ERROR
  [
    "("
    ","
    "["
  ] @_before
  .
  (_) @_left
  .
  [
    "&"
    "??"
    "^"
    "|"
    (additive_operator)
    (equality_operator)
    (logical_and_operator)
    (logical_or_operator)
    (multiplicative_operator)
    (relational_operator)
    (shift_operator)
  ] @indent.twice @extend)
  (#first-on-line? @_left)
  (#not-breaks-in? @_left))

((ERROR
  .
  _ @indent.twice @extend
  .)
  (#kind-eq? @indent.twice
    "!=" "%" "&" "&&" "*" "/" "<" "<=" "==" ">" ">=" "??" "^" "|" "||" "additive_operator" "equality_operator"
    "logical_and_operator" "logical_or_operator" "multiplicative_operator" "relational_operator" "shift_operator" "~/"))

((ERROR
  (_) @_left
  .
  [
    "&"
    "??"
    "^"
    "|"
    (additive_operator)
    (equality_operator)
    (logical_and_operator)
    (logical_or_operator)
    (multiplicative_operator)
    (relational_operator)
    (shift_operator)
  ] @extend)
  (#breaks-in? @_left))

[
  (comment)
  (string_literal)
] @opaque

; What has no `;` yet goes on below, two levels in when it is an expression
((ERROR
  [
    ";"
    "{"
    "}"
  ] @_before
  .
  (_) @indent.twice)
  (#one-line? @indent.twice)
  (#not-match? @indent.twice "[({\\[]\\s*$|^(case|const|default|final|late|var)$")
  (#not-kind-eq? @indent.twice
    "comment" "constructor_signature" "identifier" "method_signature" "switch_statement_case"
    "type_identifier"))

((ERROR
  [
    ";"
    "{"
    "}"
  ] @_before
  .
  (_) @indent.twice
  .
  [
    "."
    "="
  ])
  (#kind-eq? @indent.twice "identifier" "type_identifier"))

((ERROR
  "return" @_before
  .
  (_) @indent.twice)
  (#same-line? @_before @indent.twice))

((ERROR
  (initialized_variable_definition
    "=" @_before
    value: (_) @indent.twice @extend .))
  (#same-line? @_before @indent.twice)
  (#not-match? @extend "[({\\[]\\s*$"))

((declaration
  [
    (constant_constructor_signature)
    (constructor_signature)
    (factory_constructor_signature)
  ] @indent @extend .)
  (#not-match? @extend "[;}]\\s*$"))

((class_definition
  ";" @_end) @indent.twice @extend
  (#eq? @_end ""))

; class A implements
;     B,
;     C {}
(ERROR
  [
    "extends"
    "implements"
    "with"
  ] @indent.always.twice @extend .)

(ERROR
  [
    "extends"
    "implements"
    "with"
  ] @opener
  "," .) @indent.always.twice @extend
