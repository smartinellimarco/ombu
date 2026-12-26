; inherits: _semicolon
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (alias_initializer)
  (assert_arguments)
  (case_statement)
  (declarator)
  (expression_statement)
  (return_statement)
  (template_arguments)
] @indent

[
  (comment)
  (string_literal)
] @opaque

; The cases of a switch are at its level
(switch_statement
  (scope_statement
    (block_statement
      "{" @opener)))

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

; The style of the language puts `private:` where the class starts
(aggregate_body
  (attribute_declaration
    ":"
    .) @outdent)

; A body of one statement, without braces
([
  (catch_statement
    (scope_statement
      (_) @indent))
  (conditional_statement
    consequence: (scope_statement
      (_) @indent))
  (do_statement
    (scope_statement
      (_) @indent))
  (finally_statement
    (scope_statement
      (_) @indent))
  (for_statement
    (scope_statement
      (_) @indent))
  (foreach_statement
    (scope_statement
      (_) @indent))
  (if_statement
    consequence: (scope_statement
      (_) @indent))
  (scope_guard_statement
    (scope_statement
      (_) @indent))
  (synchronized_statement
    (scope_statement
      (_) @indent))
  (try_statement
    body: (scope_statement
      (_) @indent))
  (while_statement
    (scope_statement
      (_) @indent))
  (with_statement
    (scope_statement
      (_) @indent))
] @anchor
  (#not-kind-eq? @indent "block_statement"))

((conditional_statement
  (else) @anchor
  alternative: (scope_statement
    (_) @indent))
  (#not-kind-eq? @indent "block_statement" "conditional_statement" "if_statement"))

((if_statement
  (else) @anchor
  alternative: (scope_statement
    (_) @indent))
  (#not-kind-eq? @indent "block_statement" "conditional_statement" "if_statement"))

; version (a)
;     b;
; else
;     c;
((conditional_declaration
  [
    (condition)
    (else)
  ] @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent)
  (#not-kind-eq? @indent
    "class_declaration" "declaration_block" "else" "enum_declaration" "function_declaration" "interface_declaration"
    "mixin_template_declaration" "struct_declaration" "template_declaration" "union_declaration"
    "unittest_declaration"))

(conditional_declaration
  (condition) @indent @extend
  .
  ";" .)

((static_foreach_declaration
  ")" @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent)
  (#not-kind-eq? @indent "declaration_block"))

; A condition goes on below further in than its body
(if_condition
  (binary_expression) @indent.always)

(static_if_condition
  (expression
    (binary_expression) @indent.always))

; The attributes before it can have lines of their own
(auto_declaration
  (identifier) @anchor) @indent

; What comes after a case is still in it, until something leaves it
(case_statement) @extend

(case_statement
  [
    (break_statement)
    (continue_statement)
    (goto_statement)
    (return_statement)
  ] .) @extend.prevent-once

; A call reads as a type and its parameters until it has its `;`
(ERROR
  "=" @opener
  .
  (type)
  .
  (parameters) .) @indent @extend

; What is left open
(ERROR
  [
    (condition)
    (do)
    (else)
    (finally)
    (synchronized)
    (try)
    "="
  ] @indent @extend)

(ERROR
  [
    (if)
    (while)
  ] @opener
  .
  (if_condition) @indent @extend)

(ERROR
  [
    (catch)
    (for)
    (foreach)
    (scope)
    (with)
  ] @opener
  .
  "("
  ")" @indent @extend)

(ERROR
  [
    (case)
    (default)
  ] @opener
  ":" @indent @extend)

(ERROR
  (switch)
  "{" @opener)

; class A : B,
;     C {}
(ERROR
  [
    (class)
    (interface)
  ] @_before
  .
  (identifier)
  .
  ":" @indent @extend .)

(ERROR
  ":" @opener
  .
  (base_class)
  "," .) @indent @extend

(class_declaration
  (class) @anchor
  (base_class) @indent)

(interface_declaration
  (interface) @anchor
  (base_class) @indent)
